#!/usr/bin/env python3
"""Deterministic Markdown & SVG linter for the CFA Level 1 Obsidian vault.

Checks study notes under 01_MOC/, 02_Subjects/, and 03_Concepts/, plus all SVGs
under _assets/diagrams/. Stdlib-only, general-purpose across all subjects.
"""

from __future__ import annotations

import argparse
import html
import os
import re
import sys
import xml.etree.ElementTree as ET
from dataclasses import dataclass, field
from pathlib import Path
from typing import Dict, List, Optional, Set, Tuple


REQUIRED_FRONTMATTER_KEYS = ("topic", "subject", "status", "los_verified", "tags")
STUDY_DIRS = ("01_MOC", "02_Subjects", "03_Concepts")

TABLE_SEP_RE = re.compile(r"^\s*\|?\s*:?-{2,}:?\s*(\|\s*:?-{2,}:?\s*)+\|?\s*$")
HEADING_RE = re.compile(r"^#{1,6}\s")
BULLET_RE = re.compile(r"^(\s*)(?:[-*+]|\d+\.)\s+(.*)$")
EMBED_RE = re.compile(r"!\[\[([^\]]+)\]\]")
WIKILINK_RE = re.compile(r"(?<!!)\[\[([^\]]+)\]\]")
URL_RE = re.compile(r"https?://\S+")
HTML_ENTITY_RE = re.compile(r"&[A-Za-z0-9#]+;")
BOLD_ASTERISK_RE = re.compile(r"(?<!\*)\*\*(?!\s)(?:(?!\*\*).)+?(?<!\s)\*\*(?!\*)")
BOLD_UNDERSCORE_RE = re.compile(r"(?<![A-Za-z0-9_])__(?!\s)(?:(?!__).)+?(?<!\s)__(?![A-Za-z0-9_])")
FENCE_RE = re.compile(r"^(\s*(?:>\s*)*)(`{3,}|~{3,})(.*)$")


@dataclass
class Issue:
    level: str  # "ERROR" or "WARN"
    file: str
    line: int
    message: str

    def format(self) -> str:
        loc = f"{self.file}:{self.line}" if self.line > 0 else self.file
        return f"[{self.level}] {loc} — {self.message}"


@dataclass
class LintResult:
    issues: List[Issue] = field(default_factory=list)
    notes_checked: int = 0
    svgs_checked: int = 0

    def add(self, level: str, file: str, line: int, message: str) -> None:
        self.issues.append(Issue(level, file, line, message))

    @property
    def error_count(self) -> int:
        return sum(1 for i in self.issues if i.level == "ERROR")

    @property
    def warn_count(self) -> int:
        return sum(1 for i in self.issues if i.level == "WARN")


def find_vault_root(start: Path) -> Path:
    cur = start.resolve()
    for candidate in [cur, *cur.parents]:
        if (candidate / "01_MOC").is_dir() and (candidate / "02_Subjects").is_dir():
            return candidate
    return Path.cwd().resolve()


def build_note_index(root: Path) -> Tuple[Set[str], Set[str]]:
    """Return (lowercased stems, lowercased relative paths without .md)."""
    stems: Set[str] = set()
    relpaths: Set[str] = set()
    skip_top = {".git", ".obsidian", ".agents", "_assets", "00_Inbox"}
    for dirpath, dirnames, filenames in os.walk(root):
        rel_dir = Path(dirpath).relative_to(root)
        if rel_dir.parts and rel_dir.parts[0] in skip_top:
            dirnames[:] = []
            continue
        dirnames[:] = [d for d in dirnames if d not in skip_top and not d.startswith(".")]
        for fname in filenames:
            if fname.endswith(".md"):
                p = Path(dirpath) / fname
                rel = p.relative_to(root).as_posix()[:-3].lower()
                relpaths.add(rel)
                stems.add(p.stem.lower())
    return stems, relpaths


def parse_frontmatter(lines: List[str]) -> Tuple[Optional[Dict[str, str]], int, Optional[str]]:
    """Return (frontmatter dict, body_start_line_idx, error_msg)."""
    if not lines or lines[0].strip() != "---":
        return None, 0, "Missing opening YAML frontmatter '---' on line 1"
    end_idx = None
    for idx in range(1, len(lines)):
        if lines[idx].strip() == "---":
            end_idx = idx
            break
    if end_idx is None:
        return None, 0, "Unclosed YAML frontmatter (missing closing '---')"

    data: Dict[str, str] = {}
    current_key: Optional[str] = None
    for idx in range(1, end_idx):
        raw = lines[idx]
        if not raw.strip() or raw.lstrip().startswith("#"):
            continue
        if raw.startswith(" ") or raw.startswith("\t"):
            if current_key == "tags" and raw.lstrip().startswith("-"):
                data["tags"] = (data.get("tags", "") + " " + raw.lstrip()[1:].strip()).strip()
            continue
        if ":" in raw:
            k, v = raw.split(":", 1)
            key = k.strip()
            current_key = key
            data[key] = v.strip()
    return data, end_idx + 1, None


def strip_callout_prefix(line: str) -> Tuple[str, int]:
    """Strip leading Obsidian callout markers (`> `) and return (text, quote_depth)."""
    s = line
    depth = 0
    while True:
        stripped = s.lstrip(" ")
        if stripped.startswith(">"):
            depth += 1
            s = stripped[1:]
            if s.startswith(" "):
                s = s[1:]
        else:
            break
    return s, depth


def mask_inline_code(text: str) -> Tuple[str, List[str]]:
    """Replace inline backtick spans with CODE and return (masked_text, code_spans)."""
    out: List[str] = []
    spans: List[str] = []
    i = 0
    n = len(text)
    while i < n:
        if text[i] == "`":
            run = 1
            while i + run < n and text[i + run] == "`":
                run += 1
            closer = "`" * run
            end = text.find(closer, i + run)
            if end != -1:
                spans.append(text[i + run : end])
                out.append("CODE")
                i = end + run
                continue
        out.append(text[i])
        i += 1
    return "".join(out), spans


def split_table_row(row_text: str) -> List[str]:
    """Split a Markdown table row into cell strings, respecting escaped pipes and code/math."""
    s = row_text.strip()
    if s.startswith("|"):
        s = s[1:]
    if s.endswith("|") and not s.endswith("\\|"):
        s = s[:-1]

    cells: List[str] = []
    buf: List[str] = []
    in_code = False
    i = 0
    while i < len(s):
        ch = s[i]
        if ch == "\\" and i + 1 < len(s):
            buf.append(ch)
            buf.append(s[i + 1])
            i += 2
            continue
        if ch == "`":
            in_code = not in_code
            buf.append(ch)
            i += 1
            continue
        if ch == "|" and not in_code:
            cells.append("".join(buf).strip())
            buf = []
            i += 1
            continue
        buf.append(ch)
        i += 1
    cells.append("".join(buf).strip())
    return cells


def count_readable_words(text: str) -> int:
    """Count readable words in a bullet or cell, normalizing math and links."""
    s = text.strip()
    if not s:
        return 0
    # Replace display/inline math spans with 1 token so equations don't inflate word count
    s = re.sub(r"\$\$.*?\$\$", " MATH ", s)
    s = re.sub(r"(?<!\\)\$[^$\n]+?(?<!\\)\$", " MATH ", s)
    # Replace markdown links [label](url) -> label
    s = re.sub(r"\[([^\]]+)\]\([^)]+\)", r"\1", s)
    # Replace wikilinks [[target|alias]] -> alias (keep bare target stem as 1 link token)
    def _wikilink_sub(m: re.Match[str]) -> str:
        inner = m.group(1)
        if "|" in inner:
            return inner.split("|", 1)[1]
        return inner.split("#", 1)[0]

    s = re.sub(r"\[\[([^\]]+)\]\]", _wikilink_sub, s)
    # Strip backticks and markdown emphasis markers
    s = s.replace("`", "").replace("**", "").replace("__", "")
    # Remove isolated punctuation/arrows/math operators
    tokens = []
    for raw in s.split():
        cleaned = raw.strip(".,:;!?()[]{}\"'*·—–→←↑↓↔⟺⇒≤≥<>=/+-~")
        if cleaned:
            tokens.append(cleaned)
    return len(tokens)


def check_inline_dollars_and_mask_math(line_no_code: str) -> Tuple[str, Optional[str]]:
    """Validate inline `$` delimiters on a single line (after `$$` removal) and mask math."""
    # Remove escaped literal \$
    s = line_no_code.replace("\\$", "ESC_DOLLAR")
    positions = [m.start() for m in re.finditer(r"\$", s)]
    if not positions:
        return s, None

    # Pair valid MathJax inline math ($...$) left to right:
    # Opening $ cannot be followed by whitespace; closing $ cannot be preceded by whitespace
    # and cannot be followed immediately by a digit.
    paired_ranges: List[Tuple[int, int]] = []
    currency_positions: List[int] = []
    unmatched_positions: List[int] = []

    idx = 0
    while idx < len(positions):
        start = positions[idx]
        after = s[start + 1 : start + 2]
        # Check if this looks like bare currency ($\d...)
        is_currency_like = bool(re.match(r"\$\d[\d,.]*(?:[kKmMbB]|/yr|/mo)?(?=\s|[.,:;!?)\]]|$)", s[start:]))
        # Try finding a closing $ on this line
        found_close = None
        if after and not after.isspace():
            for j in range(idx + 1, len(positions)):
                end = positions[j]
                before_end = s[end - 1 : end]
                after_end = s[end + 1 : end + 2]
                if before_end and not before_end.isspace() and not (after_end and after_end.isdigit()):
                    segment = s[start + 1 : end]
                    # If start looked like currency and segment has no math syntax, it's two currencies!
                    has_math_syntax = any(sym in segment for sym in ("\\", "^", "_", "{", "}", "=", "+", "<", ">"))
                    if is_currency_like and not has_math_syntax:
                        break
                    found_close = j
                    break

        if found_close is not None:
            end = positions[found_close]
            paired_ranges.append((start, end))
            idx = found_close + 1
        else:
            if is_currency_like:
                currency_positions.append(start)
            else:
                unmatched_positions.append(start)
            idx += 1

    if unmatched_positions:
        return s, "Unbalanced inline '$' math delimiter"
    if len(currency_positions) >= 2:
        return s, "Multiple unescaped currency '$' on one line trigger math mode (wrap in backticks or escape \\$)"
    if currency_positions and paired_ranges:
        # Check if bare currency sits before math on same line (risky in Obsidian)
        return s, "Unescaped currency '$' mixed with LaTeX math on same line (wrap currency in backticks)"

    # Mask paired math spans
    if not paired_ranges:
        return s, None
    masked = []
    prev = 0
    for a, b in paired_ranges:
        masked.append(s[prev:a])
        masked.append("MATH")
        prev = b + 1
    masked.append(s[prev:])
    return "".join(masked), None


def lint_markdown_note(
    path: Path,
    root: Path,
    stems: Set[str],
    relpaths: Set[str],
    referenced_svgs: Set[str],
    result: LintResult,
) -> None:
    rel = path.relative_to(root).as_posix()
    text = path.read_text(encoding="utf-8")
    lines = text.splitlines()

    fm, body_start, fm_err = parse_frontmatter(lines)
    if fm_err:
        result.add("ERROR", rel, 1, fm_err)
    else:
        assert fm is not None
        for key in REQUIRED_FRONTMATTER_KEYS:
            if key not in fm or not fm[key]:
                result.add("ERROR", rel, 1, f"Missing or empty YAML frontmatter key '{key}'")
        if rel.startswith("02_Subjects/") and ("chapter" not in fm or not fm["chapter"]):
            result.add("ERROR", rel, 1, "Missing YAML frontmatter key 'chapter' in 02_Subjects note")
        if "los_verified" in fm and fm["los_verified"] not in ("true", "false"):
            result.add("ERROR", rel, 1, f"YAML 'los_verified' must be true or false (got '{fm['los_verified']}')")

    # Pass 1: Track fenced code blocks & $$ display math, check links/embeds/semicolons/bold/math
    in_fence = False
    fence_char = ""
    fence_len = 0
    in_display_math = False
    display_math_start_line = 0

    # Prepare line-level stripped representations for Pass 2 (tables & bullets)
    body_records: List[Tuple[int, str, bool]] = []  # (lineno, raw_line, is_fenced_or_math)

    for idx in range(body_start, len(lines)):
        lineno = idx + 1
        raw = lines[idx]

        fm_match = FENCE_RE.match(raw)
        if fm_match:
            marker = fm_match.group(2)
            if not in_fence:
                in_fence = True
                fence_char = marker[0]
                fence_len = len(marker)
                body_records.append((lineno, raw, True))
                continue
            elif marker[0] == fence_char and len(marker) >= fence_len:
                in_fence = False
                fence_char = ""
                fence_len = 0
                body_records.append((lineno, raw, True))
                continue

        if in_fence:
            body_records.append((lineno, raw, True))
            continue

        # Mask inline code spans and check for [[wikilinks]] trapped inside backticks
        no_code, code_spans = mask_inline_code(raw)
        for span in code_spans:
            if "[[" in span and "]]" in span:
                result.add("ERROR", rel, lineno, "Backticked [[wikilink]] breaks Obsidian linking")

        # Check SVG embeds & wikilinks
        for m in EMBED_RE.finditer(no_code):
            inner = m.group(1).strip()
            parts = inner.split("|", 1)
            target = parts[0].strip()
            if target.lower().endswith(".svg"):
                width_mod = parts[1].strip() if len(parts) == 2 else ""
                if width_mod != "760":
                    result.add("ERROR", rel, lineno, f"SVG embed '{inner}' must specify '|760'")
                svg_path = (root / target).resolve()
                if not svg_path.is_file():
                    result.add("ERROR", rel, lineno, f"Missing embedded SVG '{target}'")
                else:
                    try:
                        referenced_svgs.add(svg_path.relative_to(root).as_posix())
                    except ValueError:
                        pass

        for m in WIKILINK_RE.finditer(no_code):
            inner = m.group(1).strip()
            target = inner.split("|", 1)[0].split("#", 1)[0].strip()
            if not target:
                continue
            key = target[:-3].lower() if target.lower().endswith(".md") else target.lower()
            if key not in stems and key not in relpaths:
                result.add("ERROR", rel, lineno, f"Broken wikilink '[[{inner}]]'")

        # Track $$ display math (count unescaped $$ on line)
        dd_matches = list(re.finditer(r"(?<!\\)\$\$", no_code))
        is_table_candidate = strip_callout_prefix(no_code)[0].lstrip().startswith("|")

        # Check unescaped '|' inside math on table lines
        if is_table_candidate:
            for m in re.finditer(r"\$\$(.+?)\$\$", no_code):
                if re.search(r"(?<!\\)\|", m.group(1)):
                    result.add("ERROR", rel, lineno, "Unescaped '|' inside table display math breaks table columns")
            for m in re.finditer(r"(?<!\\)(?<!\$)\$(?!\$)([^$\n]+?)(?<!\\)(?<!\$)\$(?!\$)", no_code):
                if re.search(r"(?<!\\)\|", m.group(1)):
                    result.add("ERROR", rel, lineno, "Unescaped '|' inside table inline math breaks table columns")

        # Remove single-line $$...$$ blocks and handle multi-line $$
        line_without_dd = no_code
        if dd_matches:
            if not in_display_math and len(dd_matches) % 2 == 0:
                line_without_dd = re.sub(r"(?<!\\)\$\$.*?(?<!\\)\$\$", " MATH ", no_code)
            elif not in_display_math and len(dd_matches) % 2 == 1:
                in_display_math = True
                display_math_start_line = lineno
                # Mask from last $$ to end of line after masking full pairs before it
                first_open = dd_matches[-1].start()
                prefix = re.sub(r"(?<!\\)\$\$.*?(?<!\\)\$\$", " MATH ", no_code[:first_open])
                line_without_dd = prefix + " MATH "
            elif in_display_math and len(dd_matches) % 2 == 1:
                in_display_math = False
                first_close = dd_matches[0].end()
                suffix = re.sub(r"(?<!\\)\$\$.*?(?<!\\)\$\$", " MATH ", no_code[first_close:])
                line_without_dd = " MATH " + suffix
            else:
                body_records.append((lineno, raw, True))
                continue
        elif in_display_math:
            body_records.append((lineno, raw, True))
            continue

        # Validate & mask inline $ math
        no_math, math_err = check_inline_dollars_and_mask_math(line_without_dd)
        if math_err:
            result.add("ERROR", rel, lineno, math_err)

        # Strip URLs & HTML entities before checking semicolons
        no_urls = URL_RE.sub("URL", no_math)
        no_entities = HTML_ENTITY_RE.sub("", no_urls)
        # Also ignore callout header line `[!type]...` just in case (actually semicolons shouldn't be there either)
        if ";" in no_entities:
            result.add("ERROR", rel, lineno, "Semicolon ';' detected (split into 1 fact per line or cell)")

        # Check bold outside headings and table headers
        content_stripped, _ = strip_callout_prefix(no_math)
        is_heading = bool(HEADING_RE.match(content_stripped))
        is_table_header = False
        if content_stripped.lstrip().startswith("|") and idx + 1 < len(lines):
            next_stripped, _ = strip_callout_prefix(lines[idx + 1])
            if TABLE_SEP_RE.match(next_stripped):
                is_table_header = True

        if not is_heading and not is_table_header:
            if BOLD_ASTERISK_RE.search(content_stripped) or BOLD_UNDERSCORE_RE.search(content_stripped):
                result.add("ERROR", rel, lineno, "Bold styling outside headings/table headers (Heading-Only Bold rule)")

        body_records.append((lineno, raw, False))

    if in_fence:
        result.add("ERROR", rel, len(lines), "Unclosed fenced code block at end of file")
    if in_display_math:
        result.add("ERROR", rel, display_math_start_line, "Unclosed '$$' display math block")

    # Pass 2: Table row/word limits & bullet consecutive/nesting/word limits
    idx = 0
    n_rec = len(body_records)
    consec_bullets = 0
    prev_bullet_depth: Optional[int] = None
    blank_gap = 0

    while idx < n_rec:
        lineno, raw, is_special = body_records[idx]
        if is_special:
            consec_bullets = 0
            prev_bullet_depth = None
            blank_gap = 0
            idx += 1
            continue

        stripped, q_depth = strip_callout_prefix(raw)

        # Detect Markdown table
        if stripped.lstrip().startswith("|") and idx + 1 < n_rec:
            next_lineno, next_raw, next_special = body_records[idx + 1]
            next_stripped, next_q = strip_callout_prefix(next_raw)
            if not next_special and next_q == q_depth and TABLE_SEP_RE.match(next_stripped):
                consec_bullets = 0
                prev_bullet_depth = None
                blank_gap = 0
                data_rows = 0
                row_idx = idx + 2
                while row_idx < n_rec:
                    r_lineno, r_raw, r_special = body_records[row_idx]
                    r_stripped, r_q = strip_callout_prefix(r_raw)
                    if r_special or r_q != q_depth or not r_stripped.lstrip().startswith("|"):
                        break
                    data_rows += 1
                    for cell in split_table_row(r_stripped):
                        w = count_readable_words(cell)
                        if w > 15:
                            result.add("ERROR", rel, r_lineno, f"Table cell exceeds 15-word hard cap ({w} words)")
                        elif w > 8:
                            result.add("WARN", rel, r_lineno, f"Table cell exceeds 8-word target ({w} words)")
                    row_idx += 1
                if data_rows > 5:
                    result.add("ERROR", rel, lineno, f"Table has {data_rows} data rows (max 5 allowed)")
                idx = row_idx
                continue

        if not stripped.strip():
            blank_gap += 1
            if blank_gap >= 2:
                consec_bullets = 0
                prev_bullet_depth = None
            idx += 1
            continue

        # Reset blank gap on non-blank line
        is_callout_header = bool(re.match(r"^\[![a-zA-Z0-9_-]+\]", stripped.strip()))
        bm = BULLET_RE.match(stripped)
        if bm and not is_callout_header:
            indent = bm.group(1)
            bullet_text = bm.group(2)
            if len(indent) >= 2 or "\t" in indent:
                result.add("ERROR", rel, lineno, "Nested bullet not allowed (0 nested bullets rule)")

            if prev_bullet_depth == q_depth:
                consec_bullets += 1
            else:
                consec_bullets = 1
                prev_bullet_depth = q_depth
            blank_gap = 0

            if consec_bullets == 4:
                result.add("ERROR", rel, lineno, "More than 3 consecutive bullets in one list")

            bw = count_readable_words(bullet_text)
            if bw > 15:
                result.add("ERROR", rel, lineno, f"Bullet exceeds 15-word cap ({bw} words)")
        else:
            consec_bullets = 0
            prev_bullet_depth = None
            blank_gap = 0

        idx += 1


def parse_length(val: Optional[str]) -> Optional[float]:
    if not val:
        return None
    m = re.match(r"^\s*([+-]?\d+(?:\.\d+)?)\s*(?:px)?\s*$", val)
    return float(m.group(1)) if m else None


def estimate_text_width(text: str, font_size: float, is_bold: bool) -> float:
    total = 0.0
    for ch in text:
        if ch == " ":
            total += 0.28
        elif ch in "ilItfjr.,:;|!·'\"`":
            total += 0.34
        elif ch in "MWmw@#%&":
            total += 0.85
        elif ch.isupper():
            total += 0.67
        else:
            total += 0.56
    mult = 1.07 if is_bold else 1.0
    return total * font_size * mult


def lint_svg_file(path: Path, root: Path, referenced_svgs: Set[str], result: LintResult) -> None:
    rel = path.relative_to(root).as_posix()
    if rel not in referenced_svgs:
        result.add("ERROR", rel, 0, "Orphan SVG file not referenced by any note")

    try:
        tree = ET.parse(path)
    except ET.ParseError as exc:
        result.add("ERROR", rel, 0, f"Invalid SVG XML: {exc}")
        return

    svg_el = tree.getroot()
    tag_name = svg_el.tag.split("}")[-1]
    if tag_name != "svg":
        result.add("ERROR", rel, 0, f"Root element must be <svg>, got <{tag_name}>")
        return

    width = parse_length(svg_el.attrib.get("width"))
    height = parse_length(svg_el.attrib.get("height"))
    viewbox = svg_el.attrib.get("viewBox", "")

    if width != 760:
        result.add("ERROR", rel, 0, f"SVG width must be 760 (got '{svg_el.attrib.get('width')}')")
    if height is None or height <= 0:
        result.add("ERROR", rel, 0, f"SVG height missing or invalid ('{svg_el.attrib.get('height')}')")

    vb_parts = [p for p in re.split(r"[\s,]+", viewbox.strip()) if p]
    if len(vb_parts) != 4:
        result.add("ERROR", rel, 0, f"SVG viewBox invalid ('{viewbox}')")
    else:
        try:
            vx, vy, vw, vh = [float(p) for p in vb_parts]
            if vx != 0 or vy != 0 or vw != 760 or (height is not None and abs(vh - height) > 0.5):
                result.add(
                    "ERROR",
                    rel,
                    0,
                    f"SVG viewBox '{viewbox}' must match '0 0 760 {int(height) if height else '?'}'",
                )
        except ValueError:
            result.add("ERROR", rel, 0, f"SVG viewBox contains non-numeric values ('{viewbox}')")

    # Collect container rects (skip full canvas background and tiny bars/chips)
    containers: List[Tuple[float, float, float, float]] = []
    for el in svg_el.iter():
        if el.tag.split("}")[-1] == "rect":
            rx = parse_length(el.attrib.get("x")) or 0.0
            ry = parse_length(el.attrib.get("y")) or 0.0
            rw = parse_length(el.attrib.get("width")) or 0.0
            rh = parse_length(el.attrib.get("height")) or 0.0
            if rw >= 110 and rh >= 38 and not (rx == 0 and ry == 0 and rw >= 755):
                containers.append((rx, ry, rx + rw, ry + rh))

    # Inspect text elements
    placed_texts: List[Tuple[float, float, float, float, float, str]] = []  # (l, r, y, fs, anchor_x, txt)

    def walk(node: ET.Element, inherited_fs: Optional[float], inherited_bold: bool) -> None:
        local = node.tag.split("}")[-1]
        fs = parse_length(node.attrib.get("font-size")) or inherited_fs
        fw = node.attrib.get("font-weight", "")
        is_bold = inherited_bold or fw in ("600", "700", "800", "900", "bold")

        if local in ("text", "tspan"):
            if fs is None:
                result.add("ERROR", rel, 0, f"<{local}> missing font-size attribute")
            elif fs < 14:
                result.add("ERROR", rel, 0, f"<{local}> font-size {int(fs)}px < 14px minimum")

        if local == "text":
            full_text = html.unescape("".join(node.itertext())).strip()
            if ";" in full_text:
                result.add("ERROR", rel, 0, f"Semicolon ';' inside SVG text: '{full_text}'")

            x = parse_length(node.attrib.get("x"))
            y = parse_length(node.attrib.get("y"))
            if x is not None and y is not None and fs is not None and full_text:
                est_w = estimate_text_width(full_text, fs, is_bold)
                anchor = node.attrib.get("text-anchor", "start")
                if anchor == "middle":
                    left, right = x - est_w / 2.0, x + est_w / 2.0
                elif anchor == "end":
                    left, right = x - est_w, x
                else:
                    left, right = x, x + est_w

                if left < 8 or right > 752:
                    result.add(
                        "ERROR",
                        rel,
                        0,
                        f"SVG text overflows canvas bounds ({left:.0f}..{right:.0f}): '{full_text}'",
                    )

                # Check tightest enclosing container card (smallest area containing anchor point)
                enclosing = [
                    c for c in containers if (c[0] <= x <= c[2]) and (c[1] <= y <= c[3])
                ]
                if enclosing:
                    tightest = min(enclosing, key=lambda c: (c[2] - c[0]) * (c[3] - c[1]))
                    if left < tightest[0] + 2 or right > tightest[2] - 2:
                        result.add(
                            "ERROR",
                            rel,
                            0,
                            f"SVG text overflows card bounds ({tightest[0]:.0f}..{tightest[2]:.0f}, text {left:.0f}..{right:.0f}): '{full_text}'",
                        )

                placed_texts.append((left, right, y, fs, x, full_text))

        for child in node:
            walk(child, fs, is_bold)

    walk(svg_el, None, False)

    # Check horizontal collisions on the same row
    for i in range(len(placed_texts)):
        l1, r1, y1, fs1, _, t1 = placed_texts[i]
        for j in range(i + 1, len(placed_texts)):
            l2, r2, y2, fs2, _, t2 = placed_texts[j]
            if abs(y1 - y2) < max(fs1, fs2) * 0.78:
                overlap = min(r1, r2) - max(l1, l2)
                if overlap > 4.0:
                    result.add(
                        "ERROR",
                        rel,
                        0,
                        f"SVG text collision ({overlap:.0f}px overlap at y≈{y1:.0f}): '{t1}' vs '{t2}'",
                    )


def run_lint(root: Path, strict_warn: bool = False) -> LintResult:
    result = LintResult()
    stems, relpaths = build_note_index(root)
    referenced_svgs: Set[str] = set()

    note_files: List[Path] = []
    for d in STUDY_DIRS:
        sub = root / d
        if sub.is_dir():
            note_files.extend(sorted(sub.rglob("*.md")))

    for note in note_files:
        result.notes_checked += 1
        lint_markdown_note(note, root, stems, relpaths, referenced_svgs, result)

    diagrams_dir = root / "_assets" / "diagrams"
    if diagrams_dir.is_dir():
        for svg in sorted(diagrams_dir.rglob("*.svg")):
            result.svgs_checked += 1
            lint_svg_file(svg, root, referenced_svgs, result)

    if strict_warn:
        for issue in result.issues:
            if issue.level == "WARN":
                issue.level = "ERROR"

    return result


def main() -> int:
    parser = argparse.ArgumentParser(description="Lint CFA Obsidian vault notes and SVGs.")
    parser.add_argument("--root", type=Path, default=None, help="Vault root directory")
    parser.add_argument("--strict-warnings", action="store_true", help="Treat warnings as errors")
    parser.add_argument("--quiet-warnings", action="store_true", help="Hide WARN lines")
    args = parser.parse_args()

    root = args.root.resolve() if args.root else find_vault_root(Path(__file__).parent)
    result = run_lint(root, strict_warn=args.strict_warnings)

    for issue in result.issues:
        if args.quiet_warnings and issue.level == "WARN":
            continue
        print(issue.format())

    print(
        f"\nVault lint summary: {result.notes_checked} notes, {result.svgs_checked} SVGs | "
        f"{result.error_count} errors, {result.warn_count} warnings"
    )
    return 1 if result.error_count > 0 else 0


if __name__ == "__main__":
    sys.exit(main())

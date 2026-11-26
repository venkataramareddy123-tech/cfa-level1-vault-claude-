import Foundation
import PDFKit

func printUsage() {
    let usage = """
    Usage:
      pdf_helper info <pdf_path>
      pdf_helper split <pdf_path> <out_dir> [--chunk-size N] [--range START-END]
      pdf_helper extract-text <pdf_path> [--range START-END] [--out FILE]
      pdf_helper search <pdf_path> <query> [--max N]
    """
    print(usage)
}

func parseRange(_ spec: String, maxPage: Int) -> ClosedRange<Int>? {
    let parts = spec.split(separator: "-")
    if parts.count == 1, let single = Int(parts[0]) {
        let p = max(1, min(single, maxPage))
        return p...p
    }
    if parts.count == 2, let start = Int(parts[0]), let end = Int(parts[1]) {
        let s = max(1, min(start, maxPage))
        let e = max(s, min(end, maxPage))
        return s...e
    }
    return nil
}

func printOutline(_ outline: PDFOutline, doc: PDFDocument, depth: Int) {
    let indent = String(repeating: "  ", count: depth)
    let label = outline.label?.trimmingCharacters(in: .whitespacesAndNewlines) ?? "(Untitled)"
    var pageStr = "?"
    if let destPage = outline.destination?.page {
        let idx = doc.index(for: destPage)
        if idx != NSNotFound {
            pageStr = "\(idx + 1)"
        }
    }
    if depth > 0 {
        print("\(indent)- \(label) [p.\(pageStr)]")
    }
    for i in 0..<outline.numberOfChildren {
        if let child = outline.child(at: i) {
            printOutline(child, doc: doc, depth: depth + 1)
        }
    }
}

func cmdInfo(pdfPath: String) {
    let url = URL(fileURLWithPath: pdfPath)
    guard let doc = PDFDocument(url: url) else {
        fputs("Error: Unable to open PDF at \(pdfPath)\n", stderr)
        exit(1)
    }

    let total = doc.pageCount
    var textPages = 0
    var totalChars = 0
    for i in 0..<total {
        let s = doc.page(at: i)?.string?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        totalChars += s.count
        if s.count >= 20 {
            textPages += 1
        }
    }

    let mode = textPages == 0 ? "IMAGE_BASED (0 text-dense pages; use split + visual read_file)"
             : (textPages < total / 2 ? "MIXED (some image slides; recommend visual read_file)"
                                    : "TEXT_SEARCHABLE (extract-text + targeted visual read_file)")

    print("File: \(pdfPath)")
    print("Pages: \(total)")
    print("Text pages (>=20 chars): \(textPages)/\(total) (total chars: \(totalChars))")
    print("Recommended Mode: \(mode)")

    if let root = doc.outlineRoot, root.numberOfChildren > 0 {
        print("Outline / TOC:")
        printOutline(root, doc: doc, depth: 0)
    } else {
        print("Outline / TOC: (none)")
    }
}

func cmdSplit(pdfPath: String, outDir: String, chunkSize: Int, rangeSpec: String?) {
    let url = URL(fileURLWithPath: pdfPath)
    guard let doc = PDFDocument(url: url) else {
        fputs("Error: Unable to open PDF at \(pdfPath)\n", stderr)
        exit(1)
    }

    let total = doc.pageCount
    guard total > 0 else {
        fputs("Error: PDF has 0 pages\n", stderr)
        exit(1)
    }

    let pageRange: ClosedRange<Int>
    if let spec = rangeSpec {
        guard let parsed = parseRange(spec, maxPage: total) else {
            fputs("Error: Invalid --range '\(spec)'\n", stderr)
            exit(1)
        }
        pageRange = parsed
    } else {
        pageRange = 1...total
    }

    let fm = FileManager.default
    try? fm.createDirectory(atPath: outDir, withIntermediateDirectories: true)

    let size = max(1, chunkSize)
    var start = pageRange.lowerBound
    while start <= pageRange.upperBound {
        let end = min(start + size - 1, pageRange.upperBound)
        let chunkDoc = PDFDocument()
        for p in start...end {
            if let page = doc.page(at: p - 1) {
                chunkDoc.insert(page, at: chunkDoc.pageCount)
            }
        }
        let filename = String(format: "chunk_%03d_%03d.pdf", start, end)
        let outURL = URL(fileURLWithPath: outDir).appendingPathComponent(filename)
        if !chunkDoc.write(to: outURL) {
            fputs("Error: Failed writing \(outURL.path)\n", stderr)
            exit(1)
        }
        print("Created \(outURL.path) (pages \(start)-\(end))")
        start = end + 1
    }
}

func cmdExtractText(pdfPath: String, rangeSpec: String?, outFile: String?) {
    let url = URL(fileURLWithPath: pdfPath)
    guard let doc = PDFDocument(url: url) else {
        fputs("Error: Unable to open PDF at \(pdfPath)\n", stderr)
        exit(1)
    }
    let total = doc.pageCount
    guard total > 0 else { return }

    let pageRange: ClosedRange<Int>
    if let spec = rangeSpec {
        guard let parsed = parseRange(spec, maxPage: total) else {
            fputs("Error: Invalid --range '\(spec)'\n", stderr)
            exit(1)
        }
        pageRange = parsed
    } else {
        pageRange = 1...total
    }

    var chunks: [String] = []
    for p in pageRange {
        let text = doc.page(at: p - 1)?.string ?? ""
        chunks.append("=== Page \(p) ===\n\(text)")
    }
    let output = chunks.joined(separator: "\n\n")
    if let outPath = outFile {
        do {
            try output.write(toFile: outPath, atomically: true, encoding: .utf8)
            print("Wrote extracted text (\(pageRange.lowerBound)-\(pageRange.upperBound)) to \(outPath)")
        } catch {
            fputs("Error writing output file: \(error)\n", stderr)
            exit(1)
        }
    } else {
        print(output)
    }
}

func cmdSearch(pdfPath: String, query: String, maxMatches: Int) {
    let url = URL(fileURLWithPath: pdfPath)
    guard let doc = PDFDocument(url: url) else {
        fputs("Error: Unable to open PDF at \(pdfPath)\n", stderr)
        exit(1)
    }
    var count = 0
    for i in 0..<doc.pageCount {
        let raw = doc.page(at: i)?.string ?? ""
        if let match = raw.range(of: query, options: .caseInsensitive) {
            let startIdx = raw.index(match.lowerBound, offsetBy: -50, limitedBy: raw.startIndex) ?? raw.startIndex
            let endIdx = raw.index(match.upperBound, offsetBy: 90, limitedBy: raw.endIndex) ?? raw.endIndex
            let snippet = raw[startIdx..<endIdx]
                .replacingOccurrences(of: "\n", with: " ")
                .replacingOccurrences(of: "\r", with: " ")
            print("Page \(i + 1): ...\(snippet)...")
            count += 1
            if count >= maxMatches {
                break
            }
        }
    }
    if count == 0 {
        print("No text matches found for '\(query)'.")
    }
}

let args = CommandLine.arguments
guard args.count >= 3 else {
    printUsage()
    exit(1)
}

let subcommand = args[1]
switch subcommand {
case "info":
    cmdInfo(pdfPath: args[2])
case "split":
    guard args.count >= 4 else { printUsage(); exit(1) }
    var chunkSize = 10
    var rangeSpec: String? = nil
    var idx = 4
    while idx < args.count {
        if args[idx] == "--chunk-size", idx + 1 < args.count, let val = Int(args[idx + 1]) {
            chunkSize = val
            idx += 2
        } else if args[idx] == "--range", idx + 1 < args.count {
            rangeSpec = args[idx + 1]
            idx += 2
        } else {
            idx += 1
        }
    }
    cmdSplit(pdfPath: args[2], outDir: args[3], chunkSize: chunkSize, rangeSpec: rangeSpec)
case "extract-text":
    var rangeSpec: String? = nil
    var outFile: String? = nil
    var idx = 3
    while idx < args.count {
        if args[idx] == "--range", idx + 1 < args.count {
            rangeSpec = args[idx + 1]
            idx += 2
        } else if args[idx] == "--out", idx + 1 < args.count {
            outFile = args[idx + 1]
            idx += 2
        } else {
            idx += 1
        }
    }
    cmdExtractText(pdfPath: args[2], rangeSpec: rangeSpec, outFile: outFile)
case "search":
    guard args.count >= 4 else { printUsage(); exit(1) }
    var maxMatches = 25
    var idx = 4
    while idx < args.count {
        if args[idx] == "--max", idx + 1 < args.count, let val = Int(args[idx + 1]) {
            maxMatches = val
            idx += 2
        } else {
            idx += 1
        }
    }
    cmdSearch(pdfPath: args[2], query: args[3], maxMatches: maxMatches)
default:
    printUsage()
    exit(1)
}

import Foundation
import PDFKit

let textDenseThreshold = 150

func printUsage() {
    let usage = """
    Usage:
      pdf_helper info <pdf_path> [--quick]
      pdf_helper toc <pdf_path> [--modules]
      pdf_helper split <pdf_path> <out_dir> [--chunk-size N] [--range START-END]
      pdf_helper extract-text <pdf_path> [--range START-END] [--out FILE]
      pdf_helper search <pdf_path> <query> [--max N]
    """
    print(usage)
}

func fail(_ message: String) -> Never {
    fputs("Error: \(message)\n", stderr)
    exit(1)
}

func parseRange(_ spec: String, maxPage: Int) -> ClosedRange<Int>? {
    let parts = spec.split(separator: "-", omittingEmptySubsequences: false)
    if parts.count == 1, let single = Int(parts[0]) {
        guard single >= 1 && single <= maxPage else { return nil }
        return single...single
    }
    if parts.count == 2, let start = Int(parts[0]), let end = Int(parts[1]) {
        guard start >= 1 && end >= 1 && start <= end && start <= maxPage else {
            return nil
        }
        return start...min(end, maxPage)
    }
    return nil
}

func formatPageRanges(_ pages: [Int]) -> String {
    guard !pages.isEmpty else { return "(none)" }
    var parts: [String] = []
    var start = pages[0]
    var prev = pages[0]
    for p in pages.dropFirst() {
        if p == prev + 1 {
            prev = p
        } else {
            parts.append(start == prev ? "\(start)" : "\(start)-\(prev)")
            start = p
            prev = p
        }
    }
    parts.append(start == prev ? "\(start)" : "\(start)-\(prev)")
    return parts.joined(separator: ", ")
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

func scanRegexTOC(url: URL, totalPages: Int, includeModules: Bool) -> [(page: Int, label: String)] {
    let readingRx = try! NSRegularExpression(pattern: #"\b(READING\s+\d+\s*:[\s\S]{1,180}?)(?=\s*(?:Study Session|EXAM FOCUS|\n\s*\n|$))"#)
    let moduleRx = try! NSRegularExpression(pattern: #"\b(MODULE\s+\d+(?:\.\d+)?\s*:[\s\S]{1,140}?)(?=\s*(?:LOS\b|\n|$))"#)
    let chapterRx = try! NSRegularExpression(pattern: #"(?im)^(?:chapter|section)\s+\d+[:\s][^\n\r]{1,100}"#)

    let workerCount = totalPages >= 60 ? min(8, max(1, ProcessInfo.processInfo.activeProcessorCount)) : 1

    var workerReadings = Array(repeating: [(page: Int, label: String)](), count: workerCount)
    var workerChapters = Array(repeating: [(page: Int, label: String)](), count: workerCount)
    let lock = NSLock()

    DispatchQueue.concurrentPerform(iterations: workerCount) { workerIdx in
        guard let localDoc = PDFDocument(url: url) else { return }

        var localReadings: [(page: Int, label: String)] = []
        var localChapters: [(page: Int, label: String)] = []
        var seen = Set<String>()

        for pageIdx in stride(from: workerIdx, to: totalPages, by: workerCount) {
            autoreleasepool {
                guard let raw = localDoc.page(at: pageIdx)?.string, !raw.isEmpty else { return }
                let normalized = raw.replacingOccurrences(of: "\r", with: "\n")
                let hasReading = normalized.contains("READING ")
                let hasModule = includeModules && normalized.contains("MODULE ")

                if hasReading {
                    let nsRange = NSRange(normalized.startIndex..., in: normalized)
                    for m in readingRx.matches(in: normalized, range: nsRange) {
                        guard let r = Range(m.range(at: 1), in: normalized) else { continue }
                        let label = normalized[r]
                            .replacingOccurrences(of: "\n", with: " ")
                            .replacingOccurrences(of: "\\s+", with: " ", options: .regularExpression)
                            .trimmingCharacters(in: .whitespacesAndNewlines)
                        let key = "\(pageIdx)|R|\(label)"
                        if seen.insert(key).inserted {
                            localReadings.append((page: pageIdx + 1, label: label))
                        }
                    }
                }
                if hasModule {
                    let nsRange = NSRange(normalized.startIndex..., in: normalized)
                    for m in moduleRx.matches(in: normalized, range: nsRange) {
                        guard let r = Range(m.range(at: 1), in: normalized) else { continue }
                        let label = normalized[r]
                            .replacingOccurrences(of: "\n", with: " ")
                            .replacingOccurrences(of: "\\s+", with: " ", options: .regularExpression)
                            .trimmingCharacters(in: .whitespacesAndNewlines)
                        let key = "\(pageIdx)|M|\(label)"
                        if seen.insert(key).inserted {
                            localReadings.append((page: pageIdx + 1, label: "  \(label)"))
                        }
                    }
                }
                if !hasReading && !hasModule {
                    let head = String(normalized.prefix(800))
                    let nsRange = NSRange(head.startIndex..., in: head)
                    if let m = chapterRx.firstMatch(in: head, range: nsRange),
                       let r = Range(m.range(at: 0), in: head) {
                        let label = head[r].trimmingCharacters(in: .whitespacesAndNewlines)
                        localChapters.append((page: pageIdx + 1, label: label))
                    }
                }
            }
        }

        lock.lock()
        workerReadings[workerIdx] = localReadings
        workerChapters[workerIdx] = localChapters
        lock.unlock()
    }

    let readings = workerReadings.flatMap { $0 }
    let results = readings.isEmpty ? workerChapters.flatMap { $0 } : readings
    return results.sorted { a, b in
        if a.page != b.page { return a.page < b.page }
        return !a.label.hasPrefix("  ") && b.label.hasPrefix("  ")
    }
}

func cmdInfo(pdfPath: String, quick: Bool) {
    let url = URL(fileURLWithPath: pdfPath)
    guard let doc = PDFDocument(url: url) else {
        fail("Unable to open PDF at \(pdfPath)")
    }

    let total = doc.pageCount
    guard total > 0 else {
        fail("PDF has 0 pages: \(pdfPath)")
    }

    let indices: [Int]
    if quick && total > 25 {
        var sampled = Set<Int>()
        for k in 0..<min(5, total) { sampled.insert(k) }
        let stride = max(1, total / 20)
        var p = 0
        while p < total {
            sampled.insert(p)
            p += stride
        }
        sampled.insert(total - 1)
        indices = sampled.sorted()
    } else {
        indices = Array(0..<total)
    }

    var textDensePages = 0
    var totalChars = 0
    var lowTextPages: [Int] = []

    for i in indices {
        autoreleasepool {
            let s = doc.page(at: i)?.string?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
            totalChars += s.count
            if s.count >= textDenseThreshold {
                textDensePages += 1
            } else {
                lowTextPages.append(i + 1)
            }
        }
    }

    let checked = indices.count
    let mode = textDensePages == 0 ? "IMAGE_BASED (0 text-dense pages; use split + visual read_file)"
             : (textDensePages < checked / 2 ? "MIXED (many sparse/image slides; recommend split + visual read_file)"
                                            : "TEXT_SEARCHABLE (extract-text + targeted visual read_file)")

    print("File: \(pdfPath)")
    print("Pages: \(total)")
    if quick && checked < total {
        print("Text-dense pages (>= \(textDenseThreshold) chars, sampled \(checked)/\(total)): \(textDensePages)/\(checked) (sampled chars: \(totalChars))")
        print("Low-text sampled pages (< \(textDenseThreshold) chars): \(formatPageRanges(lowTextPages))")
    } else {
        print("Text-dense pages (>= \(textDenseThreshold) chars): \(textDensePages)/\(total) (total chars: \(totalChars))")
        print("Low-text pages (< \(textDenseThreshold) chars): \(formatPageRanges(lowTextPages))")
    }
    print("Recommended Mode: \(mode)")

    if let root = doc.outlineRoot, root.numberOfChildren > 0 {
        print("Outline / TOC:")
        printOutline(root, doc: doc, depth: 0)
    } else {
        print("Outline / TOC: (none — run 'pdf_helper toc \"\(pdfPath)\"' for heading scan)")
    }
}

func cmdTOC(pdfPath: String, includeModules: Bool) {
    let url = URL(fileURLWithPath: pdfPath)
    guard let doc = PDFDocument(url: url) else {
        fail("Unable to open PDF at \(pdfPath)")
    }
    print("File: \(pdfPath) (\(doc.pageCount) pages)")
    if let root = doc.outlineRoot, root.numberOfChildren > 0 {
        print("Outline / TOC:")
        printOutline(root, doc: doc, depth: 0)
        return
    }
    let entries = scanRegexTOC(url: url, totalPages: doc.pageCount, includeModules: includeModules)
    if entries.isEmpty {
        print("TOC (Regex Scan): (no READING/MODULE/CHAPTER headings detected)")
    } else {
        print("TOC (Regex Heading Scan):")
        for e in entries {
            print("- \(e.label) [p.\(e.page)]")
        }
    }
}

func cmdSplit(pdfPath: String, outDir: String, chunkSize: Int, rangeSpec: String?) {
    let url = URL(fileURLWithPath: pdfPath)
    guard let doc = PDFDocument(url: url) else {
        fail("Unable to open PDF at \(pdfPath)")
    }

    let total = doc.pageCount
    guard total > 0 else {
        fail("PDF has 0 pages")
    }

    let pageRange: ClosedRange<Int>
    if let spec = rangeSpec {
        guard let parsed = parseRange(spec, maxPage: total) else {
            fail("Invalid --range '\(spec)' (valid 1..\(total), START <= END)")
        }
        pageRange = parsed
    } else {
        pageRange = 1...total
    }

    let fm = FileManager.default
    try? fm.createDirectory(atPath: outDir, withIntermediateDirectories: true)

    // Clear stale chunk_*.pdf files before generating fresh chunks
    if let existing = try? fm.contentsOfDirectory(atPath: outDir) {
        for name in existing where name.hasPrefix("chunk_") && name.hasSuffix(".pdf") {
            let staleURL = URL(fileURLWithPath: outDir).appendingPathComponent(name)
            try? fm.removeItem(at: staleURL)
        }
    }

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
            fail("Failed writing \(outURL.path)")
        }
        print("Created \(outURL.path) (pages \(start)-\(end))")
        start = end + 1
    }
}

func cmdExtractText(pdfPath: String, rangeSpec: String?, outFile: String?) {
    let url = URL(fileURLWithPath: pdfPath)
    guard let doc = PDFDocument(url: url) else {
        fail("Unable to open PDF at \(pdfPath)")
    }
    let total = doc.pageCount
    guard total > 0 else { return }

    let pageRange: ClosedRange<Int>
    if let spec = rangeSpec {
        guard let parsed = parseRange(spec, maxPage: total) else {
            fail("Invalid --range '\(spec)' (valid 1..\(total), START <= END)")
        }
        pageRange = parsed
    } else {
        pageRange = 1...total
    }

    var chunks: [String] = []
    for p in pageRange {
        autoreleasepool {
            let text = doc.page(at: p - 1)?.string ?? ""
            chunks.append("=== Page \(p) ===\n\(text)")
        }
    }
    let output = chunks.joined(separator: "\n\n")
    if let outPath = outFile {
        do {
            try output.write(toFile: outPath, atomically: true, encoding: .utf8)
            print("Wrote extracted text (\(pageRange.lowerBound)-\(pageRange.upperBound)) to \(outPath)")
        } catch {
            fail("Error writing output file: \(error)")
        }
    } else {
        print(output)
    }
}

func cmdSearch(pdfPath: String, query: String, maxMatches: Int) {
    let url = URL(fileURLWithPath: pdfPath)
    guard let doc = PDFDocument(url: url) else {
        fail("Unable to open PDF at \(pdfPath)")
    }
    var count = 0
    for i in 0..<doc.pageCount {
        var done = false
        autoreleasepool {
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
                    done = true
                }
            }
        }
        if done { break }
    }
    if count == 0 {
        print("No text matches found for '\(query)'.")
    }
}

let args = CommandLine.arguments
if args.count >= 2 && (args[1] == "--help" || args[1] == "-h") {
    printUsage()
    exit(0)
}
guard args.count >= 3 else {
    printUsage()
    exit(1)
}

let subcommand = args[1]
switch subcommand {
case "info":
    var quick = false
    var idx = 3
    while idx < args.count {
        if args[idx] == "--quick" {
            quick = true
            idx += 1
        } else {
            fail("Unknown option '\(args[idx])' for info")
        }
    }
    cmdInfo(pdfPath: args[2], quick: quick)

case "toc":
    var includeModules = false
    var idx = 3
    while idx < args.count {
        if args[idx] == "--modules" {
            includeModules = true
            idx += 1
        } else {
            fail("Unknown option '\(args[idx])' for toc")
        }
    }
    cmdTOC(pdfPath: args[2], includeModules: includeModules)

case "split":
    guard args.count >= 4 else { printUsage(); exit(1) }
    var chunkSize = 10
    var rangeSpec: String? = nil
    var idx = 4
    while idx < args.count {
        if args[idx] == "--chunk-size" {
            guard idx + 1 < args.count, let val = Int(args[idx + 1]), val > 0 else {
                fail("--chunk-size requires a positive integer")
            }
            chunkSize = val
            idx += 2
        } else if args[idx] == "--range" {
            guard idx + 1 < args.count else {
                fail("--range requires START-END")
            }
            rangeSpec = args[idx + 1]
            idx += 2
        } else {
            fail("Unknown option '\(args[idx])' for split")
        }
    }
    cmdSplit(pdfPath: args[2], outDir: args[3], chunkSize: chunkSize, rangeSpec: rangeSpec)

case "extract-text":
    var rangeSpec: String? = nil
    var outFile: String? = nil
    var idx = 3
    while idx < args.count {
        if args[idx] == "--range" {
            guard idx + 1 < args.count else { fail("--range requires START-END") }
            rangeSpec = args[idx + 1]
            idx += 2
        } else if args[idx] == "--out" {
            guard idx + 1 < args.count else { fail("--out requires a file path") }
            outFile = args[idx + 1]
            idx += 2
        } else {
            fail("Unknown option '\(args[idx])' for extract-text")
        }
    }
    cmdExtractText(pdfPath: args[2], rangeSpec: rangeSpec, outFile: outFile)

case "search":
    guard args.count >= 4 else { printUsage(); exit(1) }
    var maxMatches = 25
    var idx = 4
    while idx < args.count {
        if args[idx] == "--max" {
            guard idx + 1 < args.count, let val = Int(args[idx + 1]), val > 0 else {
                fail("--max requires a positive integer")
            }
            maxMatches = val
            idx += 2
        } else {
            fail("Unknown option '\(args[idx])' for search")
        }
    }
    cmdSearch(pdfPath: args[2], query: args[3], maxMatches: maxMatches)

default:
    printUsage()
    exit(1)
}

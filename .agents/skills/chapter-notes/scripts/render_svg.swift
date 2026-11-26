import Foundation
import AppKit
import WebKit

struct RenderJob {
    let svgPath: String
    let outPath: String
}

final class SvgRenderer: NSObject, WKNavigationDelegate {
    let jobs: [RenderJob]
    let targetWidth: CGFloat
    var webView: WKWebView!
    var currentIndex = 0
    var timeoutWorkItem: DispatchWorkItem?

    init(jobs: [RenderJob], targetWidth: CGFloat) {
        self.jobs = jobs
        self.targetWidth = targetWidth
        super.init()
    }

    func start() {
        let initialFrame = NSRect(x: 0, y: 0, width: targetWidth + 32, height: 800)
        let config = WKWebViewConfiguration()
        config.websiteDataStore = .nonPersistent()
        webView = WKWebView(frame: initialFrame, configuration: config)
        webView.navigationDelegate = self
        renderNext()
    }

    func fail(_ message: String) -> Never {
        timeoutWorkItem?.cancel()
        fputs("Error: \(message)\n", stderr)
        exit(1)
    }

    func validateSvgDimensions(_ svgContent: String, path: String) throws -> CGFloat {
        let headerPattern = #"<svg\b([^>]*)>"#
        guard let headerRegex = try? NSRegularExpression(pattern: headerPattern, options: [.caseInsensitive, .dotMatchesLineSeparators]),
              let match = headerRegex.firstMatch(in: svgContent, range: NSRange(svgContent.startIndex..., in: svgContent)),
              let attrRange = Range(match.range(at: 1), in: svgContent) else {
            throw NSError(domain: "render_svg", code: 1, userInfo: [NSLocalizedDescriptionKey: "Missing <svg> root element in \(path)"])
        }
        let attrs = String(svgContent[attrRange])

        func extractAttr(_ name: String) -> String? {
            let pat = #"\b"# + NSRegularExpression.escapedPattern(for: name) + #"\s*=\s*["']([^"']+)["']"#
            guard let rx = try? NSRegularExpression(pattern: pat, options: .caseInsensitive),
                  let m = rx.firstMatch(in: attrs, range: NSRange(attrs.startIndex..., in: attrs)),
                  let r = Range(m.range(at: 1), in: attrs) else {
                return nil
            }
            return String(attrs[r]).trimmingCharacters(in: .whitespacesAndNewlines)
        }

        guard let widthStr = extractAttr("width"),
              let svgWidth = Double(widthStr.replacingOccurrences(of: "px", with: "")) else {
            throw NSError(domain: "render_svg", code: 2, userInfo: [NSLocalizedDescriptionKey: "SVG \(path) must declare explicit numeric width=\"\(Int(targetWidth))\""])
        }

        guard let vbStr = extractAttr("viewBox") else {
            throw NSError(domain: "render_svg", code: 3, userInfo: [NSLocalizedDescriptionKey: "SVG \(path) must declare explicit viewBox=\"0 0 \(Int(targetWidth)) <H>\""])
        }

        let vbParts = vbStr.split { $0 == " " || $0 == "," }.compactMap { Double($0) }
        guard vbParts.count == 4 else {
            throw NSError(domain: "render_svg", code: 4, userInfo: [NSLocalizedDescriptionKey: "Invalid viewBox '\(vbStr)' in \(path)"])
        }

        if abs(svgWidth - Double(targetWidth)) > 0.5 || abs(vbParts[2] - svgWidth) > 0.5 {
            throw NSError(
                domain: "render_svg",
                code: 5,
                userInfo: [NSLocalizedDescriptionKey: "SVG \(path) width (\(Int(svgWidth))) and viewBox width (\(Int(vbParts[2]))) must match --width \(Int(targetWidth)) (no silent CSS scaling)"]
            )
        }

        if let heightStr = extractAttr("height"),
           let svgHeight = Double(heightStr.replacingOccurrences(of: "px", with: "")),
           abs(svgHeight - vbParts[3]) > 0.5 {
            throw NSError(
                domain: "render_svg",
                code: 6,
                userInfo: [NSLocalizedDescriptionKey: "SVG \(path) height (\(Int(svgHeight))) does not match viewBox height (\(Int(vbParts[3])))"]
            )
        }

        return CGFloat(vbParts[3])
    }

    func renderNext() {
        timeoutWorkItem?.cancel()
        guard currentIndex < jobs.count else {
            exit(0)
        }

        let job = jobs[currentIndex]
        guard let svgContent = try? String(contentsOfFile: job.svgPath, encoding: .utf8) else {
            fail("Unable to read SVG at \(job.svgPath)")
        }

        do {
            _ = try validateSvgDimensions(svgContent, path: job.svgPath)
        } catch {
            fail(error.localizedDescription)
        }

        let workItem = DispatchWorkItem { [weak self] in
            self?.fail("Timed out rendering \(job.svgPath). Use BypassSandbox: true for WKWebView SVG rendering.")
        }
        timeoutWorkItem = workItem
        DispatchQueue.main.asyncAfter(deadline: .now() + 10.0, execute: workItem)

        let html = """
        <!DOCTYPE html>
        <html>
        <head>
        <meta charset="utf-8">
        <style>
          html, body {
            margin: 0;
            padding: 0;
            background: #1e1e1e;
          }
          .wrap {
            padding: 16px;
            width: \(Int(targetWidth))px;
            box-sizing: content-box;
          }
          svg {
            display: block;
          }
        </style>
        </head>
        <body>
          <div class="wrap">\(svgContent)</div>
        </body>
        </html>
        """
        webView.loadHTMLString(html, baseURL: nil)
    }

    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        fail("WKWebView navigation failed (\(error.localizedDescription)). Use BypassSandbox: true for WKWebView SVG rendering.")
    }

    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
        fail("WKWebView provisional load failed (\(error.localizedDescription)). Use BypassSandbox: true for WKWebView SVG rendering.")
    }

    func webViewWebContentProcessDidTerminate(_ webView: WKWebView) {
        fail("WKWebView WebContent process terminated (sandbox blocked WebKit GPU/IPC). Use BypassSandbox: true for WKWebView SVG rendering.")
    }

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        let job = jobs[currentIndex]
        webView.evaluateJavaScript("document.querySelector('.wrap').getBoundingClientRect().height") { [weak self] result, _ in
            guard let self = self else { return }
            let h = (result as? CGFloat) ?? (result as? Double).map { CGFloat($0) } ?? 500
            let fullWidth = self.targetWidth + 32
            let fullHeight = max(60, ceil(h))
            self.webView.frame = NSRect(x: 0, y: 0, width: fullWidth, height: fullHeight)

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) {
                let snapCfg = WKSnapshotConfiguration()
                snapCfg.rect = NSRect(x: 0, y: 0, width: fullWidth, height: fullHeight)
                self.webView.takeSnapshot(with: snapCfg) { image, snapError in
                    guard let img = image,
                          let cgImg = img.cgImage(forProposedRect: nil, context: nil, hints: nil) else {
                        self.fail("Snapshot failed for \(job.svgPath): \(snapError?.localizedDescription ?? "unknown"). Use BypassSandbox: true for WKWebView SVG rendering.")
                    }
                    let rep = NSBitmapImageRep(cgImage: cgImg)
                    guard let pngData = rep.representation(using: .png, properties: [:]) else {
                        self.fail("Error encoding PNG for \(job.outPath)")
                    }
                    let outURL = URL(fileURLWithPath: job.outPath)
                    try? FileManager.default.createDirectory(at: outURL.deletingLastPathComponent(), withIntermediateDirectories: true)
                    do {
                        try pngData.write(to: outURL)
                        print("Rendered \(job.outPath) (\(Int(fullWidth))x\(Int(fullHeight)))")
                        self.currentIndex += 1
                        self.renderNext()
                    } catch {
                        self.fail("Error writing PNG \(job.outPath): \(error.localizedDescription)")
                    }
                }
            }
        }
    }
}

func printUsage() {
    let usage = """
    Usage:
      render_svg <input.svg> <output.png> [--width N]
      render_svg --out-dir <dir> <svg1> [svg2 ...] [--width N]
    Options:
      --width N       Expected SVG width in px (default: 760)
      --out-dir DIR   Render one or more SVGs into DIR/<name>.png using one WKWebView
    """
    fputs(usage + "\n", stderr)
}

let args = Array(CommandLine.arguments.dropFirst())
var targetWidth: CGFloat = 760
var outDir: String? = nil
var positional: [String] = []

var i = 0
while i < args.count {
    let arg = args[i]
    if arg == "--help" || arg == "-h" {
        printUsage()
        exit(0)
    } else if arg == "--width" {
        guard i + 1 < args.count, let w = Double(args[i + 1]), w > 0 else {
            fputs("Error: --width requires a positive number\n", stderr)
            exit(1)
        }
        targetWidth = CGFloat(w)
        i += 2
    } else if arg == "--out-dir" {
        guard i + 1 < args.count else {
            fputs("Error: --out-dir requires a directory path\n", stderr)
            exit(1)
        }
        outDir = args[i + 1]
        i += 2
    } else if arg.hasPrefix("-") {
        fputs("Error: Unknown flag '\(arg)'\n", stderr)
        printUsage()
        exit(1)
    } else {
        positional.append(arg)
        i += 1
    }
}

var jobs: [RenderJob] = []
if let dir = outDir {
    guard !positional.isEmpty else {
        fputs("Error: --out-dir requires at least one SVG input path\n", stderr)
        printUsage()
        exit(1)
    }
    for svgPath in positional {
        let base = URL(fileURLWithPath: svgPath).deletingPathExtension().lastPathComponent
        let outPath = URL(fileURLWithPath: dir).appendingPathComponent("\(base).png").path
        jobs.append(RenderJob(svgPath: svgPath, outPath: outPath))
    }
} else {
    guard positional.count == 2 else {
        printUsage()
        exit(1)
    }
    jobs.append(RenderJob(svgPath: positional[0], outPath: positional[1]))
}

let app = NSApplication.shared
app.setActivationPolicy(.prohibited)
let renderer = SvgRenderer(jobs: jobs, targetWidth: targetWidth)
renderer.start()
app.run()

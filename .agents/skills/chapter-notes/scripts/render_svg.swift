import Foundation
import AppKit
import WebKit

final class SvgRenderer: NSObject, WKNavigationDelegate {
    let svgPath: String
    let outPath: String
    let targetWidth: CGFloat
    var webView: WKWebView!

    init(svgPath: String, outPath: String, targetWidth: CGFloat) {
        self.svgPath = svgPath
        self.outPath = outPath
        self.targetWidth = targetWidth
        super.init()
    }

    func start() {
        guard let svgContent = try? String(contentsOfFile: svgPath, encoding: .utf8) else {
            fputs("Error: Unable to read SVG at \(svgPath)\n", stderr)
            exit(1)
        }

        let initialFrame = NSRect(x: 0, y: 0, width: targetWidth + 32, height: 800)
        let config = WKWebViewConfiguration()
        webView = WKWebView(frame: initialFrame, configuration: config)
        webView.navigationDelegate = self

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
          img, svg {
            display: block;
            width: 100%;
            height: auto;
          }
        </style>
        </head>
        <body>
          <div class="wrap">\(svgContent)</div>
        </body>
        </html>
        """
        webView.loadHTMLString(html, baseURL: nil)

        DispatchQueue.main.asyncAfter(deadline: .now() + 15.0) {
            fputs("Error: Timed out rendering SVG\n", stderr)
            exit(1)
        }
    }

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        webView.evaluateJavaScript("document.querySelector('.wrap').getBoundingClientRect().height") { result, error in
            let h = (result as? CGFloat) ?? (result as? Double).map { CGFloat($0) } ?? 500
            let fullWidth = self.targetWidth + 32
            let fullHeight = max(60, ceil(h))
            webView.frame = NSRect(x: 0, y: 0, width: fullWidth, height: fullHeight)

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                let snapCfg = WKSnapshotConfiguration()
                snapCfg.rect = NSRect(x: 0, y: 0, width: fullWidth, height: fullHeight)
                webView.takeSnapshot(with: snapCfg) { image, snapError in
                    guard let img = image,
                          let cgImg = img.cgImage(forProposedRect: nil, context: nil, hints: nil) else {
                        fputs("Error taking snapshot: \(snapError?.localizedDescription ?? "unknown")\n", stderr)
                        exit(1)
                    }
                    let rep = NSBitmapImageRep(cgImage: cgImg)
                    guard let pngData = rep.representation(using: .png, properties: [:]) else {
                        fputs("Error encoding PNG\n", stderr)
                        exit(1)
                    }
                    let outURL = URL(fileURLWithPath: self.outPath)
                    try? FileManager.default.createDirectory(at: outURL.deletingLastPathComponent(), withIntermediateDirectories: true)
                    do {
                        try pngData.write(to: outURL)
                        print("Rendered \(self.outPath) (\(Int(fullWidth))x\(Int(fullHeight)))")
                        exit(0)
                    } catch {
                        fputs("Error writing PNG: \(error)\n", stderr)
                        exit(1)
                    }
                }
            }
        }
    }
}

let args = CommandLine.arguments
guard args.count >= 3 else {
    fputs("Usage: render_svg <input.svg> <output.png> [--width N]\n", stderr)
    exit(1)
}

var width: CGFloat = 880
if args.count >= 5, args[3] == "--width", let w = Double(args[4]) {
    width = CGFloat(w)
}

let app = NSApplication.shared
app.setActivationPolicy(.prohibited)
let renderer = SvgRenderer(svgPath: args[1], outPath: args[2], targetWidth: width)
renderer.start()
app.run()

import AVFoundation
import SwiftUI
import UIKit
import WebKit

extension UIColor {
    /// Tło zgodne z tłem strony (gra jest zawsze ciemna).
    static let appBackground = UIColor(red: 21 / 255, green: 26 / 255, blue: 18 / 255, alpha: 1)
}

/// Mistrz gry (index.html w pakiecie aplikacji). Lektora słychać także w trybie cichym,
/// a ekran nie gaśnie podczas nocy.
struct WebView: UIViewRepresentable {
    func makeCoordinator() -> Coordinator { Coordinator() }

    func makeUIView(context: Context) -> WKWebView {
        try? AVAudioSession.sharedInstance().setCategory(.playback)
        UIApplication.shared.isIdleTimerDisabled = true

        let configuration = WKWebViewConfiguration()
        configuration.allowsInlineMediaPlayback = true
        configuration.mediaTypesRequiringUserActionForPlayback = []

        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.navigationDelegate = context.coordinator
        webView.isOpaque = false
        webView.backgroundColor = .appBackground
        webView.scrollView.backgroundColor = .appBackground
        #if DEBUG
        webView.isInspectable = true
        #endif

        context.coordinator.load(webView)
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {}

    final class Coordinator: NSObject, WKNavigationDelegate {
        func load(_ webView: WKWebView) {
            guard let page = Bundle.main.url(forResource: "index", withExtension: "html") else { return }
            webView.loadFileURL(page, allowingReadAccessTo: page.deletingLastPathComponent())
        }

        /// iOS może ubić proces strony w tle: wczytaj ją ponownie.
        func webViewWebContentProcessDidTerminate(_ webView: WKWebView) {
            load(webView)
        }
    }
}

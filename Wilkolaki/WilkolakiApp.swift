import SwiftUI

@main
struct WilkolakiApp: App {
    var body: some Scene {
        WindowGroup {
            WebView()
                .preferredColorScheme(.dark)
                .background(Color(uiColor: .appBackground).ignoresSafeArea())
        }
    }
}

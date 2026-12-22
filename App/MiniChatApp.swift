import SwiftUI
@main struct MiniChatApp: App {
 var body: some Scene { WindowGroup { OverlayScreen() } }
}
struct OverlayScreen: UIViewControllerRepresentable {
 func makeUIViewController(context: Context) -> OverlayController { OverlayController() }
 func updateUIViewController(_ controller: OverlayController, context: Context) {}
}
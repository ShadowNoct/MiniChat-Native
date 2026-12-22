import UIKit

@MainActor
protocol OverlayHost {
    func show(_ controller: UIViewController) throws
    func hide()
}

enum OverlayHostError: Error {
    case crossApplicationHostingUnavailable
}

// Stock iOS cannot host arbitrary windows above another app.
// Fail explicitly rather than silently falling back to PiP.
@MainActor
final class SystemOverlayHost: OverlayHost {
    func show(_ controller: UIViewController) throws {
        throw OverlayHostError.crossApplicationHostingUnavailable
    }
    func hide() {}
}

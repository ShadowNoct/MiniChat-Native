import UIKit
import AVKit
import AVFoundation
import SwiftUI

final class OverlayController: UIViewController, AVPictureInPictureControllerDelegate {
 private let source = UIView()
 private let status = UILabel()
 private let call = AVPictureInPictureVideoCallViewController()
 private var pip: AVPictureInPictureController?
 override func viewDidLoad() {
  super.viewDidLoad()
  view.backgroundColor = .systemBackground
  source.backgroundColor = .secondarySystemBackground
  source.heightAnchor.constraint(equalToConstant: 80).isActive = true
  status.numberOfLines = 0
  status.text = "Native PiP experiment"
  let start = UIButton(type: .system)
  start.setTitle("Start floating test", for: .normal)
  start.addTarget(self, action: #selector(begin), for: .touchUpInside)
  let stack = UIStackView(arrangedSubviews: [source, status, start])
  stack.axis = .vertical
  stack.spacing = 20
  stack.translatesAutoresizingMaskIntoConstraints = false
  view.addSubview(stack)
  NSLayoutConstraint.activate([stack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20), stack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20), stack.centerYAnchor.constraint(equalTo: view.centerYAnchor)])
  guard AVPictureInPictureController.isPictureInPictureSupported() else { status.text = "PiP unsupported"; return }
  call.preferredContentSize = CGSize(width: 320, height: 40)
  call.view.backgroundColor = .clear
  let host = UIHostingController(rootView: Text("MiniChat: native test").font(.system(size: 15, weight: .semibold)).foregroundColor(.white).frame(maxWidth: .infinity, maxHeight: .infinity).background(Color.black.opacity(0.35)))
  call.addChild(host)
  host.view.backgroundColor = .clear
  host.view.frame = call.view.bounds
  host.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
  call.view.addSubview(host.view)
  host.didMove(toParent: call)
  pip = AVPictureInPictureController(contentSource: .init(activeVideoCallSourceView: source, contentViewController: call))
  pip?.delegate = self
 }
 @objc private func begin() {
  do { try AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback, options: [.mixWithOthers]); try AVAudioSession.sharedInstance().setActive(true) } catch { status.text = error.localizedDescription; return }
  guard let pip, pip.isPictureInPicturePossible else { status.text = "PiP not ready or unsupported"; return }
  pip.startPictureInPicture()
 }
 func pictureInPictureController(_ pictureInPictureController: AVPictureInPictureController, failedToStartPictureInPictureWithError error: Error) { status.text = error.localizedDescription }
 func pictureInPictureControllerDidStopPictureInPicture(_ pictureInPictureController: AVPictureInPictureController) { status.text = "PiP stopped"; try? AVAudioSession.sharedInstance().setActive(false) }
}
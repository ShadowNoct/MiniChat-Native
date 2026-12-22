import SwiftUI

struct ChatOverlay: View {
    let messages: [String]
    var body: some View {
        VStack(alignment: .leading, spacing: 3) {
            ForEach(Array(messages.suffix(3).enumerated()), id: \.offset) { item in
                Text(item.element)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.white)
                    .lineLimit(2)
            }
        }
        .padding(6)
        .background(Color.black.opacity(0.35))
        .allowsHitTesting(false)
    }
}

import SwiftUI

struct MochiButton: View {
    let title: String
    var style: ButtonStyle = .primary
    let action: () -> Void

    enum ButtonStyle {
        case primary, secondary
    }

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 16, weight: .semibold, design: .rounded))
                .foregroundColor(style == .primary ? .white : MochiTheme.primary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(RoundedRectangle(cornerRadius: 16).fill(style == .primary ? MochiTheme.primary : .clear))
                .overlay(RoundedRectangle(cornerRadius: 16)
                    .stroke(style == .secondary ? MochiTheme.primary : .clear, lineWidth: 2))
        }
    }
}

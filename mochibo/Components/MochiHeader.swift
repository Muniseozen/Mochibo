import SwiftUI

struct MochiHeader: View {
    let title: String
    var showBack: Bool = false
    var onBack: (() -> Void)? = nil
    var trailing: (() -> AnyView)? = nil

    var body: some View {
        HStack(spacing: 12) {
            if showBack {
                Button {
                    onBack?()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(width: 36, height: 36)
                        .background(Color.white.opacity(0.2))
                        .clipShape(Circle())
                }

                Spacer()

                Text(title)
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .foregroundColor(.white)

                Spacer()

                if let trailing {
                    trailing()
                } else {
                    Color.clear.frame(width: 36, height: 36)
                }
            } else {
                Spacer()

                Text(title)
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .foregroundColor(.white)

                if let trailing {
                    trailing()
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(MochiTheme.primary)
    }
}

#Preview {
    VStack(spacing: 0) {
        MochiHeader(title: "フレーズ帳")
        MochiHeader(title: "フレーズを追加", showBack: true)
        MochiHeader(
            title: "練習",
            showBack: true,
            trailing: {
                AnyView(
                    Image(systemName: "gearshape")
                        .font(.system(size: 16))
                        .foregroundColor(MochiTheme.textSecondary)
                )
            }
        )
        Spacer()
    }
    .background(MochiTheme.backgroundWhite)
}

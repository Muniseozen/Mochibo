import SwiftUI

struct AuthHeaderView: View {
    var expression: MochiCharacter.MochiExpression = .happy
    @Binding var language: AppLanguage
    var subtitle: String

    var body: some View {
        ZStack(alignment: .bottom) {
            MochiTheme.headerGradient.frame(height: 340)

            VStack {
                HStack {
                    Spacer()
                    LanguageToggleButton(language: $language)
                        .padding(.trailing, 20)
                        .padding(.top, 52)
                }
                Spacer()
            }
            .frame(height: 340)

            VStack(spacing: 4) {
                Text("mochibo")
                    .font(.custom("PottaOne-Regular", size: 40))
                    .foregroundColor(.white)
                Text(subtitle)
                    .font(.system(size: 16, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.84))
            }
            .offset(y: -168)

            WaveShape().fill(MochiTheme.backgroundWhite).frame(height: 60)

            MochiCharacter(expression: expression, size: 140)
                .offset(y: -20)
                .animation(.spring(response: 0.48, dampingFraction: 0.72), value: expression)
        }
        .frame(height: 340)
        .clipped()
    }
}

// MARK: - Language Toggle

struct LanguageToggleButton: View {
    @Binding var language: AppLanguage

    var body: some View {
        Menu {
            ForEach(AppLanguage.allCases, id: \.self) { lang in
                Button {
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) { language = lang }
                } label: {
                    HStack {
                        Text(lang.rawValue)
                        if lang == language { Image(systemName: "checkmark") }
                    }
                }
            }
        } label: {
            HStack(spacing: 8) {
                Image(systemName: "globe").font(.system(size: 14, weight: .medium))
                Text(language.code).font(.system(size: 12, weight: .semibold, design: .rounded))
            }
            .foregroundColor(.white)
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color.white.opacity(0.16))
            .clipShape(Capsule())
        }
    }
}

// MARK: - Wave

struct WaveShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        let w = rect.width, h = rect.height
        p.move(to: CGPoint(x: 0, y: h * 0.48))
        p.addCurve(to: CGPoint(x: w, y: h * 0.48),
                    control1: CGPoint(x: w * 0.36, y: -h * 0.28),
                    control2: CGPoint(x: w * 0.64, y: h * 1.28))
        p.addLine(to: CGPoint(x: w, y: h))
        p.addLine(to: CGPoint(x: 0, y: h))
        p.closeSubpath()
        return p
    }
}

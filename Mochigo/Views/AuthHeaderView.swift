//
//  AuthHeaderView.swift
//  Mochigo
//
//  Created by Munise Ozen on 2026/03/19.
//

import SwiftUI

struct AuthHeaderView: View {
    var expression: MochiCharacter.MochiExpression = .happy
    @Binding var language: AppLanguage
    var subtitle: String

    var body: some View {
        ZStack(alignment: .bottom) {
            // Green gradient background
            MochiTheme.headerGradient
                .frame(height: 340)

            // Decorative circles
            Circle()
                .stroke(Color.white.opacity(0.1), lineWidth: 1)
                .frame(width: 300, height: 300)
                .offset(x: 120, y: -80)

            Circle()
                .stroke(Color.white.opacity(0.08), lineWidth: 1)
                .frame(width: 200, height: 200)
                .offset(x: -140, y: -28)

            // Language toggle button - top right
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

            // App title
            VStack(spacing: 4) {
                Text("mochigo")
                    .font(.system(size: 42, weight: .bold, design: .rounded))
                    .foregroundColor(.white)

                Text(subtitle)
                    .font(.system(size: 15, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.85))
                    .animation(.easeInOut(duration: 0.3), value: subtitle)
            }
            .offset(y: -168)

            // Curved bottom edge
            WaveShape()
                .fill(MochiTheme.background)
                .frame(height: 60)

            // Mochi character peeking over the wave
            MochiCharacter(expression: expression, size: 140)
                .offset(y: -20)
                .animation(.spring(response: 0.5, dampingFraction: 0.7), value: expression)
        }
        .frame(height: 340)
        .clipped()
    }
}

// MARK: - Language Toggle Button

struct LanguageToggleButton: View {
    @Binding var language: AppLanguage

    var body: some View {
        Menu {
            ForEach(AppLanguage.allCases, id: \.self) { lang in
                Button {
                    withAnimation(.spring(response: 0.4)) {
                        language = lang
                    }
                } label: {
                    HStack {
                        Text(lang.rawValue)
                        if lang == language {
                            Image(systemName: "checkmark")
                        }
                    }
                }
            }
        } label: {
            HStack(spacing: 8) {
                Image(systemName: "globe")
                    .font(.system(size: 14, weight: .medium))
                Text(language.code)
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
            }
            .foregroundColor(.white)
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color.white.opacity(0.15))
            .clipShape(Capsule())
        }
    }
}

// MARK: - Wave Shape

struct WaveShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width
        let h = rect.height

        path.move(to: CGPoint(x: 0, y: h * 0.5))
        path.addCurve(
            to: CGPoint(x: w, y: h * 0.5),
            control1: CGPoint(x: w * 0.35, y: -h * 0.3),
            control2: CGPoint(x: w * 0.65, y: h * 1.3)
        )
        path.addLine(to: CGPoint(x: w, y: h))
        path.addLine(to: CGPoint(x: 0, y: h))
        path.closeSubpath()

        return path
    }
}

#Preview {
    VStack {
        AuthHeaderView(language: .constant(.ja), subtitle: "言語をかんたんに学ぼう")
        Spacer()
    }
    .background(MochiTheme.background)
    .ignoresSafeArea()
}

//
//  MochiCharacter.swift
//  Mochigo
//
//  Created by Munise Ozen on 2026/03/19.
//

import SwiftUI

struct MochiCharacter: View {
    var expression: MochiExpression = .happy
    var size: CGFloat = 180
    @State private var bounceOffset: CGFloat = 0
    @State private var armAngle: Double = 0

    enum MochiExpression {
        case happy, excited, thinking
    }

    var body: some View {
        ZStack {
            // Shadow
            Ellipse()
                .fill(Color.black.opacity(0.08))
                .frame(width: size * 0.7, height: size * 0.12)
                .offset(y: size * 0.42 - bounceOffset * 0.3)

            // Left arm
            MochiArm(isLeft: true)
                .stroke(MochiTheme.textPrimary, style: StrokeStyle(lineWidth: 3, lineCap: .round))
                .frame(width: 40, height: 30)
                .offset(x: -size * 0.38, y: size * 0.05)
                .rotationEffect(.degrees(-armAngle), anchor: .trailing)

            // Right arm
            MochiArm(isLeft: false)
                .stroke(MochiTheme.textPrimary, style: StrokeStyle(lineWidth: 3, lineCap: .round))
                .frame(width: 40, height: 30)
                .offset(x: size * 0.38, y: size * 0.05)
                .rotationEffect(.degrees(armAngle), anchor: .leading)

            // Main mochi body - squishy blob shape
            MochiBodyShape()
                .fill(MochiTheme.mochiBody)
                .frame(width: size, height: size * 0.85)
                .shadow(color: Color.black.opacity(0.06), radius: 8, y: 4)

            // Body outline
            MochiBodyShape()
                .stroke(Color.black.opacity(0.08), lineWidth: 1)
                .frame(width: size, height: size * 0.85)

            // Face group
            VStack(spacing: 0) {
                // Eyes
                HStack(spacing: size * 0.18) {
                    MochiEye(size: size * 0.13, expression: expression)
                    MochiEye(size: size * 0.13, expression: expression, isRight: true)
                }

                // Mouth
                MochiMouth(expression: expression)
                    .frame(width: size * 0.15, height: size * 0.08)
                    .padding(.top, 8)
            }
            .offset(y: -size * 0.03)

            // Cheeks
            HStack(spacing: size * 0.42) {
                Circle()
                    .fill(MochiTheme.mochiCheek.opacity(0.5))
                    .frame(width: size * 0.12, height: size * 0.1)
                Circle()
                    .fill(MochiTheme.mochiCheek.opacity(0.5))
                    .frame(width: size * 0.12, height: size * 0.1)
            }
            .offset(y: size * 0.05)

            // Small matcha leaf on top
            MatchaLeaf()
                .frame(width: 22, height: 28)
                .offset(x: size * 0.08, y: -size * 0.38)
        }
        .offset(y: bounceOffset)
        .onAppear {
            withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                bounceOffset = -8
            }
            withAnimation(.easeInOut(duration: 2.0).repeatForever(autoreverses: true)) {
                armAngle = 15
            }
        }
    }
}

// MARK: - Mochi Body Shape

struct MochiBodyShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width
        let h = rect.height

        // Squishy blob - wider at bottom like a mochi
        path.move(to: CGPoint(x: w * 0.5, y: 0))

        // Top right curve
        path.addCurve(
            to: CGPoint(x: w * 0.95, y: h * 0.45),
            control1: CGPoint(x: w * 0.78, y: 0),
            control2: CGPoint(x: w * 0.95, y: h * 0.18)
        )

        // Right side to bottom
        path.addCurve(
            to: CGPoint(x: w * 0.78, y: h * 0.92),
            control1: CGPoint(x: w * 0.95, y: h * 0.72),
            control2: CGPoint(x: w * 0.92, y: h * 0.88)
        )

        // Bottom curve (flat and wide)
        path.addCurve(
            to: CGPoint(x: w * 0.22, y: h * 0.92),
            control1: CGPoint(x: w * 0.65, y: h),
            control2: CGPoint(x: w * 0.35, y: h)
        )

        // Left side up
        path.addCurve(
            to: CGPoint(x: w * 0.05, y: h * 0.45),
            control1: CGPoint(x: w * 0.08, y: h * 0.88),
            control2: CGPoint(x: w * 0.05, y: h * 0.72)
        )

        // Top left curve
        path.addCurve(
            to: CGPoint(x: w * 0.5, y: 0),
            control1: CGPoint(x: w * 0.05, y: h * 0.18),
            control2: CGPoint(x: w * 0.22, y: 0)
        )

        return path
    }
}

// MARK: - Eye

struct MochiEye: View {
    let size: CGFloat
    var expression: MochiCharacter.MochiExpression = .happy
    var isRight: Bool = false

    var body: some View {
        ZStack {
            switch expression {
            case .happy:
                // Round cute eyes
                Circle()
                    .fill(MochiTheme.textPrimary)
                    .frame(width: size, height: size)
                // Eye highlight
                Circle()
                    .fill(Color.white)
                    .frame(width: size * 0.35, height: size * 0.35)
                    .offset(x: -size * 0.12, y: -size * 0.12)

            case .excited:
                // Star/sparkle eyes
                Circle()
                    .fill(MochiTheme.textPrimary)
                    .frame(width: size * 1.1, height: size * 1.1)
                Image(systemName: "star.fill")
                    .font(.system(size: size * 0.5))
                    .foregroundColor(.white)

            case .thinking:
                // Looking up eyes
                Ellipse()
                    .fill(MochiTheme.textPrimary)
                    .frame(width: size, height: size * 0.9)
                    .offset(y: -2)
                Circle()
                    .fill(Color.white)
                    .frame(width: size * 0.3, height: size * 0.3)
                    .offset(x: isRight ? size * 0.1 : -size * 0.1, y: -size * 0.2)
            }
        }
    }
}

// MARK: - Mouth

struct MochiMouth: Shape {
    var expression: MochiCharacter.MochiExpression = .happy

    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width
        let h = rect.height

        switch expression {
        case .happy:
            // Small happy curve
            path.move(to: CGPoint(x: w * 0.15, y: h * 0.3))
            path.addQuadCurve(
                to: CGPoint(x: w * 0.85, y: h * 0.3),
                control: CGPoint(x: w * 0.5, y: h * 1.0)
            )
        case .excited:
            // Open smile
            path.move(to: CGPoint(x: w * 0.05, y: h * 0.2))
            path.addQuadCurve(
                to: CGPoint(x: w * 0.95, y: h * 0.2),
                control: CGPoint(x: w * 0.5, y: h * 1.2)
            )
            path.closeSubpath()
        case .thinking:
            // Small 'o' mouth
            path.addEllipse(in: CGRect(x: w * 0.3, y: 0, width: w * 0.4, height: h * 0.7))
        }

        return path
    }
}

// MARK: - Arm

struct MochiArm: Shape {
    let isLeft: Bool

    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width
        let h = rect.height

        if isLeft {
            path.move(to: CGPoint(x: w, y: h * 0.5))
            path.addCurve(
                to: CGPoint(x: 0, y: 0),
                control1: CGPoint(x: w * 0.5, y: h * 0.3),
                control2: CGPoint(x: w * 0.2, y: h * 0.1)
            )
            // Little hand wave
            path.move(to: CGPoint(x: 0, y: 0))
            path.addLine(to: CGPoint(x: w * 0.1, y: h * 0.25))
            path.move(to: CGPoint(x: 0, y: 0))
            path.addLine(to: CGPoint(x: w * 0.18, y: h * 0.05))
        } else {
            path.move(to: CGPoint(x: 0, y: h * 0.5))
            path.addCurve(
                to: CGPoint(x: w, y: 0),
                control1: CGPoint(x: w * 0.5, y: h * 0.3),
                control2: CGPoint(x: w * 0.8, y: h * 0.1)
            )
            path.move(to: CGPoint(x: w, y: 0))
            path.addLine(to: CGPoint(x: w * 0.9, y: h * 0.25))
            path.move(to: CGPoint(x: w, y: 0))
            path.addLine(to: CGPoint(x: w * 0.82, y: h * 0.05))
        }

        return path
    }
}

// MARK: - Matcha Leaf

struct MatchaLeaf: View {
    var body: some View {
        ZStack {
            // Leaf shape
            LeafShape()
                .fill(MochiTheme.primary)
                .rotationEffect(.degrees(-30))
            // Stem
            LeafShape()
                .stroke(MochiTheme.primaryDark, lineWidth: 1)
                .rotationEffect(.degrees(-30))
        }
    }
}

struct LeafShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width
        let h = rect.height

        path.move(to: CGPoint(x: w * 0.5, y: 0))
        path.addQuadCurve(
            to: CGPoint(x: w * 0.5, y: h),
            control: CGPoint(x: w * 1.2, y: h * 0.5)
        )
        path.addQuadCurve(
            to: CGPoint(x: w * 0.5, y: 0),
            control: CGPoint(x: -w * 0.2, y: h * 0.5)
        )

        return path
    }
}

// MARK: - Preview

#Preview("Happy") {
    MochiCharacter(expression: .happy)
        .padding()
        .background(MochiTheme.primary.opacity(0.3))
}

#Preview("Excited") {
    MochiCharacter(expression: .excited)
        .padding()
        .background(MochiTheme.primary.opacity(0.3))
}

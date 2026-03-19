import SwiftUI

struct MochiCharacter: View {
    var expression: MochiExpression = .happy
    var size: CGFloat = 180
    @State private var bounce: CGFloat = 0
    @State private var armAngle: Double = 0

    enum MochiExpression {
        case happy, excited, thinking
    }

    var body: some View {
        ZStack {
            Ellipse()
                .fill(Color.black.opacity(0.08))
                .frame(width: size * 0.7, height: size * 0.12)
                .offset(y: size * 0.44)

            MochiArm(isLeft: true)
                .stroke(MochiTheme.textPrimary, style: StrokeStyle(lineWidth: 3, lineCap: .round))
                .frame(width: 40, height: 28)
                .offset(x: -size * 0.36, y: size * 0.04)
                .rotationEffect(.degrees(-armAngle), anchor: .trailing)

            MochiArm(isLeft: false)
                .stroke(MochiTheme.textPrimary, style: StrokeStyle(lineWidth: 3, lineCap: .round))
                .frame(width: 40, height: 28)
                .offset(x: size * 0.36, y: size * 0.04)
                .rotationEffect(.degrees(armAngle), anchor: .leading)

            MochiBodyShape()
                .fill(MochiTheme.mochiBody)
                .frame(width: size, height: size * 0.84)
                .shadow(color: .black.opacity(0.06), radius: 8, y: 4)

            MochiBodyShape()
                .stroke(Color.black.opacity(0.08), lineWidth: 1)
                .frame(width: size, height: size * 0.84)

            VStack(spacing: 0) {
                HStack(spacing: size * 0.16) {
                    MochiEye(size: size * 0.12, expression: expression)
                    MochiEye(size: size * 0.12, expression: expression, isRight: true)
                }
                MochiMouth(expression: expression)
                    .frame(width: size * 0.16, height: size * 0.08)
                    .padding(.top, 8)
            }
            .offset(y: -size * 0.04)

            HStack(spacing: size * 0.4) {
                Circle().fill(MochiTheme.mochiCheek.opacity(0.5))
                    .frame(width: size * 0.12)
                Circle().fill(MochiTheme.mochiCheek.opacity(0.5))
                    .frame(width: size * 0.12)
            }
            .offset(y: size * 0.04)

            MatchaLeaf()
                .frame(width: 20, height: 24)
                .offset(x: size * 0.08, y: -size * 0.36)
        }
        .offset(y: bounce)
        .onAppear {
            withAnimation(.easeInOut(duration: 1.6).repeatForever(autoreverses: true)) {
                bounce = -8
            }
            withAnimation(.easeInOut(duration: 2.0).repeatForever(autoreverses: true)) {
                armAngle = 16
            }
        }
    }
}

// MARK: - Body

struct MochiBodyShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        let w = rect.width, h = rect.height
        p.move(to: CGPoint(x: w * 0.5, y: 0))
        p.addCurve(to: CGPoint(x: w * 0.96, y: h * 0.44),
                    control1: CGPoint(x: w * 0.76, y: 0),
                    control2: CGPoint(x: w * 0.96, y: h * 0.16))
        p.addCurve(to: CGPoint(x: w * 0.76, y: h * 0.92),
                    control1: CGPoint(x: w * 0.96, y: h * 0.72),
                    control2: CGPoint(x: w * 0.92, y: h * 0.88))
        p.addCurve(to: CGPoint(x: w * 0.24, y: h * 0.92),
                    control1: CGPoint(x: w * 0.64, y: h),
                    control2: CGPoint(x: w * 0.36, y: h))
        p.addCurve(to: CGPoint(x: w * 0.04, y: h * 0.44),
                    control1: CGPoint(x: w * 0.08, y: h * 0.88),
                    control2: CGPoint(x: w * 0.04, y: h * 0.72))
        p.addCurve(to: CGPoint(x: w * 0.5, y: 0),
                    control1: CGPoint(x: w * 0.04, y: h * 0.16),
                    control2: CGPoint(x: w * 0.24, y: 0))
        return p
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
                Circle().fill(MochiTheme.textPrimary).frame(width: size)
                Circle().fill(.white).frame(width: size * 0.36)
                    .offset(x: -size * 0.12, y: -size * 0.12)
            case .excited:
                Circle().fill(MochiTheme.textPrimary).frame(width: size * 1.12)
                Image(systemName: "star.fill").font(.system(size: size * 0.48)).foregroundColor(.white)
            case .thinking:
                Ellipse().fill(MochiTheme.textPrimary).frame(width: size, height: size * 0.88)
                Circle().fill(.white).frame(width: size * 0.28)
                    .offset(x: isRight ? size * 0.08 : -size * 0.08, y: -size * 0.2)
            }
        }
    }
}

// MARK: - Mouth

struct MochiMouth: Shape {
    var expression: MochiCharacter.MochiExpression = .happy

    func path(in rect: CGRect) -> Path {
        var p = Path()
        let w = rect.width, h = rect.height
        switch expression {
        case .happy:
            p.move(to: CGPoint(x: w * 0.16, y: h * 0.28))
            p.addQuadCurve(to: CGPoint(x: w * 0.84, y: h * 0.28), control: CGPoint(x: w * 0.5, y: h))
        case .excited:
            p.move(to: CGPoint(x: w * 0.04, y: h * 0.2))
            p.addQuadCurve(to: CGPoint(x: w * 0.96, y: h * 0.2), control: CGPoint(x: w * 0.5, y: h * 1.2))
            p.closeSubpath()
        case .thinking:
            p.addEllipse(in: CGRect(x: w * 0.28, y: 0, width: w * 0.44, height: h * 0.68))
        }
        return p
    }
}

// MARK: - Arm

struct MochiArm: Shape {
    let isLeft: Bool

    func path(in rect: CGRect) -> Path {
        var p = Path()
        let w = rect.width, h = rect.height
        if isLeft {
            p.move(to: CGPoint(x: w, y: h * 0.48))
            p.addCurve(to: CGPoint(x: 0, y: 0),
                        control1: CGPoint(x: w * 0.48, y: h * 0.28),
                        control2: CGPoint(x: w * 0.2, y: h * 0.08))
            p.move(to: CGPoint(x: 0, y: 0))
            p.addLine(to: CGPoint(x: w * 0.08, y: h * 0.24))
            p.move(to: CGPoint(x: 0, y: 0))
            p.addLine(to: CGPoint(x: w * 0.16, y: h * 0.04))
        } else {
            p.move(to: CGPoint(x: 0, y: h * 0.48))
            p.addCurve(to: CGPoint(x: w, y: 0),
                        control1: CGPoint(x: w * 0.52, y: h * 0.28),
                        control2: CGPoint(x: w * 0.8, y: h * 0.08))
            p.move(to: CGPoint(x: w, y: 0))
            p.addLine(to: CGPoint(x: w * 0.92, y: h * 0.24))
            p.move(to: CGPoint(x: w, y: 0))
            p.addLine(to: CGPoint(x: w * 0.84, y: h * 0.04))
        }
        return p
    }
}

// MARK: - Leaf

struct MatchaLeaf: View {
    var body: some View {
        LeafShape()
            .fill(MochiTheme.primary)
            .overlay(LeafShape().stroke(MochiTheme.primaryDark, lineWidth: 1))
            .rotationEffect(.degrees(-28))
    }
}

struct LeafShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        let w = rect.width, h = rect.height
        p.move(to: CGPoint(x: w * 0.5, y: 0))
        p.addQuadCurve(to: CGPoint(x: w * 0.5, y: h), control: CGPoint(x: w * 1.2, y: h * 0.5))
        p.addQuadCurve(to: CGPoint(x: w * 0.5, y: 0), control: CGPoint(x: -w * 0.2, y: h * 0.5))
        return p
    }
}

#Preview { MochiCharacter(expression: .happy).padding() }

import SwiftUI

struct MainTabView: View {
    @Binding var language: AppLanguage
    @State private var selectedTab = 0

    private var l: L10n { L10n(lang: language) }

    private var tabs: [(icon: String, iconFilled: String, label: String)] {
        [
            ("house",                        "house.fill",                        l.tabHome),
            ("dumbbell",                     "dumbbell.fill",                     l.tabTraining),
            ("bubble.left.and.bubble.right", "bubble.left.and.bubble.right.fill", l.tabConversation),
            ("bookmark",                     "bookmark.fill",                     l.tabMyPhrases),
            ("person",                       "person.fill",                       l.tabProfile),
        ]
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch selectedTab {
                case 0: HomeView(language: $language)
                case 1: TrainingView(language: $language)
                case 2: ConversationView(language: $language)
                case 3: BookListView(language: $language)
                case 4: ProfileView(language: $language)
                default: HomeView(language: $language)
                }
            }
            .padding(.bottom, 48)
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            tabBar
        }
        .background(MochiTheme.backgroundWhite)
        .ignoresSafeArea(.keyboard)
    }

    // MARK: - Tab Bar

    private var tabBar: some View {
        VStack(spacing: 0) {
            GeometryReader { geo in
                let tabWidth = geo.size.width / CGFloat(tabs.count)
                let notchCenterX = tabWidth * (CGFloat(selectedTab) + 0.5)

                ZStack(alignment: .top) {
                    TabBarShape(notchCenterX: notchCenterX, notchRadius: 28)
                        .fill(.white)
                        .shadow(color: .black.opacity(0.06), radius: 3, y: 1)

                    Circle()
                        .fill(MochiTheme.primary)
                        .frame(width: 48, height: 48)
                        .shadow(color: MochiTheme.primary.opacity(0.24), radius: 8, y: 4)
                        .overlay(
                            Image(systemName: tabs[selectedTab].iconFilled)
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                        )
                        .offset(x: notchCenterX - geo.size.width / 2, y: -16)

                    HStack(spacing: 0) {
                        ForEach(0..<tabs.count, id: \.self) { index in
                            tabButton(index: index)
                        }
                    }
                    .padding(.top, 12)
                }
            }
            .frame(height:48)

            // Safe area底を白で埋める
            Rectangle()
                .fill(.white)
                .ignoresSafeArea(edges: .bottom)
                .frame(height: 0)
        }
    }

    // MARK: - Tab Button

    private func tabButton(index: Int) -> some View {
        let isSelected = selectedTab == index

        return Button {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.76)) {
                selectedTab = index
            }
        } label: {
            VStack(spacing: 4) {
                if isSelected {
                    Color.clear.frame(height: 24)
                } else {
                    Image(systemName: tabs[index].icon)
                        .font(.system(size: 20))
                        .foregroundColor(MochiTheme.textSecondary.opacity(0.5))
                        .frame(height: 24)
                }

                Text(tabs[index].label)
                    .font(.system(size: 10, weight: isSelected ? .bold : .regular, design: .rounded))
                    .foregroundColor(isSelected ? MochiTheme.primary : MochiTheme.textSecondary.opacity(0.5))
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .frame(maxWidth: .infinity)
        }
    }
}

// MARK: - Tab Bar Shape

struct TabBarShape: Shape {
    var notchCenterX: CGFloat
    var notchRadius: CGFloat

    var animatableData: CGFloat {
        get { notchCenterX }
        set { notchCenterX = newValue }
    }

    func path(in rect: CGRect) -> Path {
        let cornerRadius: CGFloat = 12
        
        let halfNotch: CGFloat = notchRadius * 2
        let notchDepth: CGFloat = notchRadius * 1

        // ノッチ中心を端でも崩れないようにクランプ
        let minX = cornerRadius + halfNotch + 4
        let maxX = rect.width - cornerRadius - halfNotch - 0
        let cx = min(max(notchCenterX, minX), maxX)

        let leftEdge = cx - halfNotch
        let rightEdge = cx + halfNotch
        let curveW: CGFloat = halfNotch * 0.33

        var p = Path()

        p.move(to: CGPoint(x: cornerRadius, y: 0))
        p.addLine(to: CGPoint(x: leftEdge, y: 0))

        // Left side of notch
        p.addCurve(
            to: CGPoint(x: cx, y: -notchDepth),
            control1: CGPoint(x: leftEdge + curveW, y: 0),
            control2: CGPoint(x: cx - curveW * 2, y: -notchDepth)
        )
        // Right side of notch
        p.addCurve(
            to: CGPoint(x: rightEdge, y: 0),
            control1: CGPoint(x: cx + curveW * 1, y: -notchDepth),
            control2: CGPoint(x: rightEdge - curveW, y: 0)
        )

        p.addLine(to: CGPoint(x: rect.width - cornerRadius, y: 0))
        p.addQuadCurve(
            to: CGPoint(x: rect.width, y: cornerRadius),
            control: CGPoint(x: rect.width, y: 0)
        )
        p.addLine(to: CGPoint(x: rect.width, y: rect.height))
        p.addLine(to: CGPoint(x: 0, y: rect.height))
        p.addLine(to: CGPoint(x: 0, y: cornerRadius))
        p.addQuadCurve(
            to: CGPoint(x: cornerRadius, y: 0),
            control: CGPoint(x: 0, y: 0)
        )

        return p
    }
}

#Preview {
    MainTabView(language: .constant(.ja))
        .environmentObject(AuthService())
        .environmentObject(FirestoreService())
}

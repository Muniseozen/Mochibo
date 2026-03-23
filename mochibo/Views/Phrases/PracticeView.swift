import SwiftUI

struct PracticeView: View {
    let language: AppLanguage
    var phrases: [Phrase]

    @Environment(\.dismiss) private var dismiss
    @State private var currentIndex = 0
    @State private var isFlipped = false
    @State private var dragOffset: CGSize = .zero
    @State private var cardRotation: Double = 0
    @State private var showResult = false
    @State private var rememberedCount = 0

    private var l: L10n { L10n(lang: language) }

    private var currentPhrase: Phrase? {
        currentIndex < phrases.count ? phrases[currentIndex] : nil
    }

    private var progress: CGFloat {
        phrases.isEmpty ? 0 : CGFloat(currentIndex) / CGFloat(phrases.count)
    }

    var body: some View {
        ZStack {
            MochiTheme.backgroundWhite.ignoresSafeArea()

            VStack(spacing: 0) {
                practiceHeader

                VStack(spacing: 24) {
                    progressBar

                    if showResult {
                        resultView
                    } else if let phrase = currentPhrase {
                        Spacer()
                        cardView(phrase)
                        Spacer()
                        swipeHint
                    } else {
                        Spacer()
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 40)
            }
        }
    }

    // MARK: - Header

    private var practiceHeader: some View {
        ZStack {
            Text(l.practiceTitle)
                .font(.system(size: 18, weight: .bold, design: .rounded))
                .foregroundColor(MochiTheme.textPrimary)

            HStack {
                Button { dismiss() } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(MochiTheme.textSecondary)
                        .frame(width: 32, height: 32)
                        .background(MochiTheme.textSecondary.opacity(0.1))
                        .clipShape(Circle())
                }
                Spacer()
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 16)
    }

    // MARK: - Progress Bar

    private var progressBar: some View {
        VStack(spacing: 8) {
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(MochiTheme.primary.opacity(0.12))
                        .frame(height: 8)
                    RoundedRectangle(cornerRadius: 8)
                        .fill(
                            LinearGradient(
                                colors: [MochiTheme.primary, MochiTheme.primaryLight],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: max(8, geo.size.width * progress), height: 8)
                        .animation(.spring(response: 0.4, dampingFraction: 0.85), value: progress)
                }
            }
            .frame(height: 8)

            Text("\(currentIndex) / \(phrases.count)")
                .font(.system(size: 12, weight: .medium, design: .rounded))
                .foregroundColor(MochiTheme.textSecondary)
        }
    }

    // MARK: - Card

    private func cardView(_ phrase: Phrase) -> some View {
        ZStack {
            // Base card
            RoundedRectangle(cornerRadius: 24)
                .fill(.white)
                .shadow(color: .black.opacity(0.06), radius: 16, y: 6)

            // Swipe feedback overlay
            if dragOffset.width > 0 {
                RoundedRectangle(cornerRadius: 24)
                    .fill(MochiTheme.primary.opacity(min(Double(dragOffset.width) / 200, 0.4)))
                    .overlay(
                        VStack(spacing: 8) {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.system(size: 52))
                            Text(l.practiceRemembered)
                                .font(.system(size: 16, weight: .semibold, design: .rounded))
                        }
                        .foregroundColor(MochiTheme.primary)
                        .opacity(min(Double(dragOffset.width) / 120, 1))
                    )
            } else if dragOffset.width < 0 {
                RoundedRectangle(cornerRadius: 24)
                    .fill(MochiTheme.mochiCheek.opacity(min(Double(-dragOffset.width) / 200, 0.4)))
                    .overlay(
                        VStack(spacing: 8) {
                            Image(systemName: "arrow.counterclockwise.circle.fill")
                                .font(.system(size: 52))
                            Text(l.practiceAgain)
                                .font(.system(size: 16, weight: .semibold, design: .rounded))
                        }
                        .foregroundColor(MochiTheme.mochiCheek)
                        .opacity(min(Double(-dragOffset.width) / 120, 1))
                    )
            }

            // Card content
            VStack(spacing: 20) {
                Text(phrase.originalText)
                    .font(.system(size: 32, weight: .bold, design: .rounded))
                    .foregroundColor(MochiTheme.textPrimary)
                    .multilineTextAlignment(.center)

                if isFlipped {
                    divider
                    Text(phrase.translatedText)
                        .font(.system(size: 22, weight: .medium, design: .rounded))
                        .foregroundColor(MochiTheme.primary)
                        .multilineTextAlignment(.center)
                        .transition(.opacity.combined(with: .offset(y: 8)))
                } else {
                    tapHint
                }
            }
            .padding(32)
        }
        .frame(height: 320)
        .offset(x: dragOffset.width)
        .rotationEffect(.degrees(cardRotation))
        .gesture(
            DragGesture()
                .onChanged { value in
                    dragOffset = value.translation
                    cardRotation = Double(value.translation.width) / 24
                }
                .onEnded { value in
                    handleSwipe(value.translation.width)
                }
        )
        .onTapGesture {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.85)) {
                isFlipped = true
            }
        }
        .animation(.spring(response: 0.4, dampingFraction: 0.85), value: dragOffset)
    }

    private var divider: some View {
        HStack(spacing: 12) {
            Rectangle()
                .fill(MochiTheme.primary.opacity(0.2))
                .frame(height: 1)
            Image(systemName: "arrow.down")
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(MochiTheme.primary.opacity(0.4))
            Rectangle()
                .fill(MochiTheme.primary.opacity(0.2))
                .frame(height: 1)
        }
    }

    private var tapHint: some View {
        HStack(spacing: 8) {
            Image(systemName: "hand.tap")
                .font(.system(size: 14))
            Text(l.practiceTapToReveal)
                .font(.system(size: 14, design: .rounded))
        }
        .foregroundColor(MochiTheme.textSecondary.opacity(0.6))
        .padding(.top, 8)
    }

    // MARK: - Swipe Hint

    private var swipeHint: some View {
        HStack {
            HStack(spacing: 8) {
                Image(systemName: "arrow.left")
                    .font(.system(size: 14, weight: .medium))
                Text(l.practiceAgain)
                    .font(.system(size: 14, weight: .medium, design: .rounded))
            }
            .foregroundColor(MochiTheme.mochiCheek)

            Spacer()

            HStack(spacing: 8) {
                Text(l.practiceRemembered)
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                Image(systemName: "arrow.right")
                    .font(.system(size: 14, weight: .medium))
            }
            .foregroundColor(MochiTheme.primary)
        }
        .padding(.horizontal, 8)
    }

    // MARK: - Result

    private var resultView: some View {
        VStack(spacing: 24) {
            Spacer()

            MochiCharacter(expression: .excited, size: 140)

            Text(l.practiceComplete)
                .font(.system(size: 26, weight: .bold, design: .rounded))
                .foregroundColor(MochiTheme.textPrimary)

            // Score badge
            HStack(spacing: 8) {
                Image(systemName: "star.fill")
                    .foregroundColor(MochiTheme.primaryLight)
                Text(l.practiceScore(rememberedCount, phrases.count))
                    .font(.system(size: 16, weight: .medium, design: .rounded))
                    .foregroundColor(MochiTheme.textSecondary)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(
                Capsule()
                    .fill(MochiTheme.primaryLight.opacity(0.12))
            )

            MochiButton(title: l.practiceClose) {
                dismiss()
            }
            .padding(.top, 16)

            Spacer()
        }
    }

    // MARK: - Helpers

    private func handleSwipe(_ width: CGFloat) {
        if width > 120 {
            rememberedCount += 1
            dismissCard()
        } else if width < -120 {
            dismissCard()
        } else {
            dragOffset = .zero
            cardRotation = 0
        }
    }

    private func dismissCard() {
        let direction: CGFloat = dragOffset.width > 0 ? 1 : -1
        withAnimation(.easeOut(duration: 0.3)) {
            dragOffset.width = direction * 500
            cardRotation = Double(direction) * 20
        }
        Task {
            try? await Task.sleep(for: .milliseconds(300))
            dragOffset = .zero
            cardRotation = 0
            isFlipped = false
            currentIndex += 1
            if currentIndex >= phrases.count {
                withAnimation(.spring(response: 0.4, dampingFraction: 0.85)) {
                    showResult = true
                }
            }
        }
    }
}

#Preview {
    PracticeView(
        language: .ja,
        phrases: [
            Phrase(originalText: "ありがとう", translatedText: "Thank you"),
            Phrase(originalText: "おはよう", translatedText: "Good morning"),
            Phrase(originalText: "さようなら", translatedText: "Goodbye")
        ]
    )
}

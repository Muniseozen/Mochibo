import SwiftUI

struct MyPhrasesView: View {
    @Binding var language: AppLanguage
    let book: VocabularyBook
    @EnvironmentObject var firestoreService: FirestoreService
    @Environment(\.dismiss) private var dismiss

    @State private var showAddSheet = false
    @State private var showPractice = false

    private var l: L10n { L10n(lang: language) }

    var body: some View {
        ZStack {
            MochiTheme.backgroundWhite.ignoresSafeArea()

            VStack(spacing: 0) {
                header

                if firestoreService.phrases.isEmpty {
                    emptyState
                } else {
                    phraseCards
                    practiceButton
                }
            }
        }
        .sheet(isPresented: $showAddSheet) {
            AddPhraseView(language: language, bookId: book.id ?? "")
                .environmentObject(firestoreService)
        }
        .fullScreenCover(isPresented: $showPractice) {
            PracticeView(language: language, phrases: firestoreService.phrases.shuffled())
        }
        .onAppear {
            if let id = book.id {
                firestoreService.startListeningPhrases(bookId: id)
            }
        }
        .onDisappear {
            firestoreService.stopListeningPhrases()
        }
    }

    // MARK: - Header

    private var header: some View {
        VStack(alignment: .trailing, spacing: 12) {
            MochiHeader(title: book.name, showBack: true, onBack: { dismiss() })

            Button { showAddSheet = true } label: {
                HStack(spacing: 4) {
                    Image(systemName: "plus")
                        .font(.system(size: 14, weight: .semibold))
                    Text(l.phraseAdd)
                        .font(.system(size: 14, weight: .semibold, design: .rounded))
                }
                .foregroundColor(.white)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(MochiTheme.primary)
                .clipShape(Capsule())
            }
            .padding(.trailing, 24)
        }
    }

    // MARK: - Empty State

    private var emptyState: some View {
        VStack(spacing: 16) {
            Spacer()
            MochiCharacter(expression: .thinking, size: 120)

            Text(l.phraseEmptyTitle)
                .font(.system(size: 20, weight: .semibold, design: .rounded))
                .foregroundColor(MochiTheme.textPrimary)

            Text(l.phraseEmptyDescription)
                .font(.system(size: 14, design: .rounded))
                .foregroundColor(MochiTheme.textSecondary)
                .multilineTextAlignment(.center)

            MochiButton(title: l.phraseAddFirst) {
                showAddSheet = true
            }
            .padding(.horizontal, 48)
            .padding(.top, 8)

            Spacer()
        }
        .padding(.horizontal, 16)
    }

    // MARK: - Phrase Cards

    private var phraseCards: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(firestoreService.phrases) { phrase in
                    phraseCard(phrase)
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .padding(.bottom, 120)
        }
    }

    private func phraseCard(_ phrase: Phrase) -> some View {
        HStack(spacing: 16) {
            VStack(alignment: .leading, spacing: 4) {
                Text(phrase.originalText)
                    .font(.system(size: 16, weight: .semibold, design: .rounded))
                    .foregroundColor(MochiTheme.textPrimary)
                Text(phrase.translatedText)
                    .font(.system(size: 14, design: .rounded))
                    .foregroundColor(MochiTheme.textSecondary)
            }

            Spacer()

            Button {
                Task {
                    guard let bookId = book.id else { return }
                    try? await firestoreService.deletePhrase(bookId: bookId, phrase: phrase)
                }
            } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(MochiTheme.textSecondary.opacity(0.5))
                    .frame(width: 28, height: 28)
                    .background(MochiTheme.textSecondary.opacity(0.08))
                    .clipShape(Circle())
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.white)
                .shadow(color: .black.opacity(0.04), radius: 8, y: 2)
        )
    }

    // MARK: - Practice Button

    private var practiceButton: some View {
        MochiButton(title: l.practiceStart) {
            showPractice = true
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 16)
    }
}

#Preview {
    MyPhrasesView(
        language: .constant(.ja),
        book: VocabularyBook(name: "日常生活", icon: "sun.max.fill")
    )
    .environmentObject(FirestoreService())
}

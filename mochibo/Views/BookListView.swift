import SwiftUI

struct BookListView: View {
    @Binding var language: AppLanguage
    @EnvironmentObject var firestoreService: FirestoreService

    @State private var showAddBook = false
    @State private var selectedBook: VocabularyBook?

    private var l: L10n { L10n(lang: language) }

    var body: some View {
        ZStack {
            MochiTheme.backgroundWhite.ignoresSafeArea()

            VStack(spacing: 0) {
                header

                if firestoreService.books.isEmpty {
                    emptyState
                } else {
                    bookGrid
                }
            }
        }
        .sheet(isPresented: $showAddBook) {
            AddBookView(language: language)
                .environmentObject(firestoreService)
        }
        .fullScreenCover(item: $selectedBook) { book in
            MyPhrasesView(language: $language, book: book)
                .environmentObject(firestoreService)
        }
    }

    // MARK: - Header

    private var header: some View {
        VStack(alignment: .trailing, spacing: 12) {
            MochiHeader(title: l.tabMyPhrases)

            Button { showAddBook = true } label: {
                HStack(spacing: 4) {
                    Image(systemName: "plus")
                        .font(.system(size: 14, weight: .semibold))
                    Text(l.bookAdd)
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

            Text(l.bookEmptyTitle)
                .font(.system(size: 20, weight: .semibold, design: .rounded))
                .foregroundColor(MochiTheme.textPrimary)

            Text(l.bookEmptyDescription)
                .font(.system(size: 14, design: .rounded))
                .foregroundColor(MochiTheme.textSecondary)
                .multilineTextAlignment(.center)

            MochiButton(title: l.bookAddFirst) {
                showAddBook = true
            }
            .padding(.horizontal, 48)
            .padding(.top, 8)

            Spacer()
        }
        .padding(.horizontal, 16)
    }

    // MARK: - Book Grid

    private var bookGrid: some View {
        ScrollView {
            LazyVGrid(columns: [GridItem(.flexible(), spacing: 16), GridItem(.flexible(), spacing: 16)], spacing: 16) {
                ForEach(firestoreService.books) { book in
                    bookCard(book)
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 12)
            .padding(.bottom, 120)
        }
    }

    private func bookCard(_ book: VocabularyBook) -> some View {
        Button {
            selectedBook = book
        } label: {
            VStack(spacing: 12) {
                Image(systemName: book.icon)
                    .font(.system(size: 28))
                    .foregroundColor(MochiTheme.primary)

                Text(book.name)
                    .font(.system(size: 16, weight: .semibold, design: .rounded))
                    .foregroundColor(MochiTheme.textPrimary)
                    .lineLimit(2)
                    .multilineTextAlignment(.center)

                Text(l.wordCount(book.phraseCount))
                    .font(.system(size: 12, design: .rounded))
                    .foregroundColor(MochiTheme.textSecondary)
            }
            .frame(maxWidth: .infinity)
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(.white)
                    .shadow(color: .black.opacity(0.04), radius: 8, y: 2)
            )
        }
    }
}

#Preview {
    BookListView(language: .constant(.ja))
        .environmentObject(FirestoreService())
}

import SwiftUI

struct AddPhraseView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var firestoreService: FirestoreService

    let language: AppLanguage
    let bookId: String

    @State private var originalText = ""
    @State private var translatedText = ""
    @State private var isSaving = false
    @FocusState private var focusedField: Field?

    private var l: L10n { L10n(lang: language) }

    private enum Field {
        case original, translated
    }

    private var canSave: Bool {
        !originalText.trimmingCharacters(in: .whitespaces).isEmpty &&
        !translatedText.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        ZStack {
            MochiTheme.backgroundWhite.ignoresSafeArea()

            VStack(spacing: 0) {
                sheetHeader

                VStack(spacing: 24) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(l.phraseOriginal)
                            .font(.system(size: 14, weight: .medium, design: .rounded))
                            .foregroundColor(MochiTheme.textSecondary)
                        MochiTextField(
                            placeholder: l.phraseOriginalPlaceholder,
                            text: $originalText,
                            icon: "text.quote"
                        )
                        .focused($focusedField, equals: .original)
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text(l.phraseTranslation)
                            .font(.system(size: 14, weight: .medium, design: .rounded))
                            .foregroundColor(MochiTheme.textSecondary)
                        MochiTextField(
                            placeholder: l.phraseTranslationPlaceholder,
                            text: $translatedText,
                            icon: "character.book.closed"
                        )
                        .focused($focusedField, equals: .translated)
                    }

                    MochiButton(title: l.phraseSave) {
                        save()
                    }
                    .opacity(canSave && !isSaving ? 1 : 0.5)
                    .disabled(!canSave || isSaving)

                    Spacer()
                }
                .padding(.horizontal, 16)
                .padding(.top, 24)
            }
        }
        .onAppear { focusedField = .original }
    }

    // MARK: - Sheet Header

    private var sheetHeader: some View {
        ZStack {
            Text(l.phraseAddTitle)
                .font(.system(size: 18, weight: .bold, design: .rounded))
                .foregroundColor(MochiTheme.textPrimary)

            HStack {
                Button { dismiss() } label: {
                    Text(l.phraseCancel)
                        .font(.system(size: 14, weight: .medium, design: .rounded))
                        .foregroundColor(MochiTheme.textSecondary)
                }
                Spacer()
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 16)
    }

    // MARK: - Helpers

    private func save() {
        isSaving = true
        Task {
            do {
                try await firestoreService.addPhrase(
                    bookId: bookId,
                    originalText: originalText.trimmingCharacters(in: .whitespaces),
                    translatedText: translatedText.trimmingCharacters(in: .whitespaces)
                )
                dismiss()
            } catch {
                isSaving = false
            }
        }
    }
}

#Preview {
    AddPhraseView(language: .ja, bookId: "preview")
        .environmentObject(FirestoreService())
}

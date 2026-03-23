import SwiftUI

struct AddBookView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var firestoreService: FirestoreService

    let language: AppLanguage

    @State private var name = ""
    @State private var selectedIcon = "book.fill"
    @State private var isSaving = false
    @FocusState private var isFocused: Bool

    private var l: L10n { L10n(lang: language) }

    private let icons = [
        "book.fill", "sun.max.fill", "airplane", "briefcase.fill",
        "cart.fill", "fork.knife", "heart.fill", "star.fill",
        "music.note", "gamecontroller.fill", "graduationcap.fill", "globe"
    ]

    private var canSave: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        ZStack {
            MochiTheme.backgroundWhite.ignoresSafeArea()

            VStack(spacing: 0) {
                sheetHeader

                VStack(spacing: 24) {
                    // 名前入力
                    VStack(alignment: .leading, spacing: 8) {
                        Text(l.bookName)
                            .font(.system(size: 14, weight: .medium, design: .rounded))
                            .foregroundColor(MochiTheme.textSecondary)
                        MochiTextField(
                            placeholder: l.bookNamePlaceholder,
                            text: $name,
                            icon: "pencil"
                        )
                        .focused($isFocused)
                    }

                    // アイコン選択
                    VStack(alignment: .leading, spacing: 8) {
                        Text(l.bookIcon)
                            .font(.system(size: 14, weight: .medium, design: .rounded))
                            .foregroundColor(MochiTheme.textSecondary)

                        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 6), spacing: 12) {
                            ForEach(icons, id: \.self) { icon in
                                Button {
                                    selectedIcon = icon
                                } label: {
                                    Image(systemName: icon)
                                        .font(.system(size: 20))
                                        .foregroundColor(selectedIcon == icon ? .white : MochiTheme.textSecondary)
                                        .frame(width: 44, height: 44)
                                        .background(
                                            RoundedRectangle(cornerRadius: 12)
                                                .fill(selectedIcon == icon ? MochiTheme.primary : MochiTheme.textSecondary.opacity(0.08))
                                        )
                                }
                            }
                        }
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
        .onAppear { isFocused = true }
    }

    // MARK: - Sheet Header

    private var sheetHeader: some View {
        ZStack {
            Text(l.bookAddTitle)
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
                try await firestoreService.addBook(
                    name: name.trimmingCharacters(in: .whitespaces),
                    icon: selectedIcon
                )
                dismiss()
            } catch {
                isSaving = false
            }
        }
    }
}

#Preview {
    AddBookView(language: .ja)
        .environmentObject(FirestoreService())
}

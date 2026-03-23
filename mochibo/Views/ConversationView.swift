import SwiftUI

struct ConversationView: View {
    @Binding var language: AppLanguage

    private var l: L10n { L10n(lang: language) }

    var body: some View {
        NavigationStack {
            VStack {
                Spacer()
                Image(systemName: "bubble.left.and.bubble.right.fill")
                    .font(.system(size: 48))
                    .foregroundColor(MochiTheme.primary)
                Text(l.tabConversation)
                    .font(.system(size: 20, weight: .semibold, design: .rounded))
                    .foregroundColor(MochiTheme.textPrimary)
                    .padding(.top, 24)
                Spacer()
            }
            .frame(maxWidth: .infinity)
            .background(MochiTheme.backgroundWhite)
        }
    }
}

#Preview {
    ConversationView(language: .constant(.ja))
}

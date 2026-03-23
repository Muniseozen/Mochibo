import SwiftUI

struct HomeView: View {
    @Binding var language: AppLanguage

    private var l: L10n { L10n(lang: language) }

    var body: some View {
        NavigationStack {
            VStack {
                Spacer()
                MochiCharacter(expression: .happy, size: 120)
                Text(l.tabHome)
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
    HomeView(language: .constant(.ja))
}

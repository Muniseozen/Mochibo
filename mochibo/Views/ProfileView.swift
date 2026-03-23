import SwiftUI

struct ProfileView: View {
    @Binding var language: AppLanguage
    @EnvironmentObject var authService: AuthService

    private var l: L10n { L10n(lang: language) }

    var body: some View {
        ZStack {
            MochiTheme.backgroundWhite.ignoresSafeArea()

            VStack(spacing: 24) {
                Spacer()

                Image(systemName: "person.fill")
                    .font(.system(size: 48))
                    .foregroundColor(MochiTheme.primary)

                Text(authService.currentUser?.email ?? l.tabProfile)
                    .font(.system(size: 20, weight: .semibold, design: .rounded))
                    .foregroundColor(MochiTheme.textPrimary)

                Spacer()

                Button {
                    authService.signOut()
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "rectangle.portrait.and.arrow.right")
                            .font(.system(size: 14, weight: .medium))
                        Text(l.signOutButton)
                            .font(.system(size: 16, weight: .semibold, design: .rounded))
                    }
                    .foregroundColor(.red)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .frame(maxWidth: .infinity)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(.red.opacity(0.08))
                    )
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 120)
            }
        }
    }
}

#Preview {
    ProfileView(language: .constant(.ja))
        .environmentObject(AuthService())
}

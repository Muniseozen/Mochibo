import SwiftUI

enum AuthMode {
    case signUp, signIn, recovery
}

struct ContentView: View {
    @EnvironmentObject var authService: AuthService
    @EnvironmentObject var firestoreService: FirestoreService

    @State private var mode: AuthMode = .signUp
    @State private var language: AppLanguage = .ja
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var recoverySubmitted = false

    private var l: L10n { L10n(lang: language) }

    private var expression: MochiCharacter.MochiExpression {
        switch mode {
        case .signUp: .happy
        case .signIn: .excited
        case .recovery: .thinking
        }
    }

    var body: some View {
        if authService.isAuthenticated {
            MainTabView(language: $language)
                .onAppear { firestoreService.startListening() }
        } else {
            authView
        }
    }

    // MARK: - Auth View

    private var authView: some View {
        ScrollView {
            VStack(spacing: 0) {
                AuthHeaderView(expression: expression, language: $language, subtitle: l.subtitle)

                VStack(spacing: 24) {
                    title
                    formFields
                    errorBanner
                    actionButton
                    footerLinks
                }
                .padding(.horizontal, 16)
                .padding(.top, 16)
                .padding(.bottom, 40)
                .animation(.spring(response: 0.44, dampingFraction: 0.84), value: mode)
                .animation(.easeInOut(duration: 0.28), value: language)
            }
        }
        .background(MochiTheme.backgroundWhite)
        .ignoresSafeArea(edges: .top)
    }

    // MARK: - Title

    @ViewBuilder
    private var title: some View {
        switch mode {
        case .signUp:
            EmptyView()
        case .signIn:
            Text(l.welcomeBack)
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .foregroundColor(MochiTheme.textPrimary)
        case .recovery:
            VStack(spacing: 8) {
                Text(l.passwordRecovery)
                    .font(.system(size: 24, weight: .bold, design: .rounded))
                    .foregroundColor(MochiTheme.textPrimary)
                Text(l.recoveryDescription)
                    .font(.system(size: 14, design: .rounded))
                    .foregroundColor(MochiTheme.textSecondary)
                    .multilineTextAlignment(.center)
            }
        }
    }

    // MARK: - Fields

    @ViewBuilder
    private var formFields: some View {
        switch mode {
        case .signUp:
            VStack(spacing: 16) {
                field(l.email) { MochiTextField(placeholder: "you@example.com", text: $email, icon: "envelope") }
                field(l.password) { MochiTextField(placeholder: "••••••••", text: $password, isSecure: true, icon: "lock") }
                field(l.confirmPassword) { MochiTextField(placeholder: "••••••••", text: $confirmPassword, isSecure: true, icon: "lock") }
            }
        case .signIn:
            VStack(spacing: 16) {
                field(l.email) { MochiTextField(placeholder: "you@example.com", text: $email, icon: "envelope") }
                field(l.password) { MochiTextField(placeholder: "••••••••", text: $password, isSecure: true, icon: "lock") }
            }
        case .recovery:
            if recoverySubmitted {
                VStack(spacing: 16) {
                    Image(systemName: "envelope.badge.shield.half.filled")
                        .font(.system(size: 48)).foregroundColor(MochiTheme.primary)
                    Text(l.checkEmail)
                        .font(.system(size: 20, weight: .semibold, design: .rounded)).foregroundColor(MochiTheme.textPrimary)
                    Text(l.recoverySentTo(email))
                        .font(.system(size: 14, design: .rounded)).foregroundColor(MochiTheme.textSecondary).multilineTextAlignment(.center)
                }
            } else {
                field(l.email) { MochiTextField(placeholder: "you@example.com", text: $email, icon: "envelope") }
            }
        }
    }

    // MARK: - Error Banner

    @ViewBuilder
    private var errorBanner: some View {
        if let error = authService.errorMessage {
            HStack(spacing: 8) {
                Image(systemName: "exclamationmark.triangle.fill")
                    .font(.system(size: 14))
                Text(error)
                    .font(.system(size: 12, design: .rounded))
                    .lineLimit(3)
            }
            .foregroundColor(.red)
            .padding(12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(.red.opacity(0.08))
            )
            .transition(.opacity.combined(with: .offset(y: 8)))
        }
    }

    // MARK: - Button

    @ViewBuilder
    private var actionButton: some View {
        switch mode {
        case .signUp:
            VStack(spacing: 8) {
                MochiButton(title: l.signUp) {
                    guard password == confirmPassword else {
                        authService.errorMessage = l.passwordMismatch
                        return
                    }
                    Task { await authService.signUp(email: email, password: password) }
                }
                .opacity(authService.isLoading ? 0.6 : 1)
                .disabled(authService.isLoading)

                if authService.isLoading { ProgressView().tint(MochiTheme.primary) }
            }
        case .signIn:
            VStack(spacing: 16) {
                VStack(spacing: 8) {
                    MochiButton(title: l.signIn) {
                        Task { await authService.signIn(email: email, password: password) }
                    }
                    .opacity(authService.isLoading ? 0.6 : 1)
                    .disabled(authService.isLoading)

                    if authService.isLoading { ProgressView().tint(MochiTheme.primary) }
                }
                Button(l.forgotPassword) { switchMode(to: .recovery) }
                    .font(.system(size: 14, design: .rounded)).foregroundColor(MochiTheme.textSecondary)
            }
        case .recovery:
            if recoverySubmitted {
                MochiButton(title: l.backToSignIn) { recoverySubmitted = false; switchMode(to: .signIn) }
            } else {
                VStack(spacing: 8) {
                    MochiButton(title: l.recover) {
                        Task {
                            let success = await authService.resetPassword(email: email)
                            if success {
                                withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) { recoverySubmitted = true }
                            }
                        }
                    }
                    .opacity(authService.isLoading ? 0.6 : 1)
                    .disabled(authService.isLoading)

                    if authService.isLoading { ProgressView().tint(MochiTheme.primary) }
                }
            }
        }
    }

    // MARK: - Footer

    @ViewBuilder
    private var footerLinks: some View {
        switch mode {
        case .signUp:
            linkRow(l.alreadyHaveAccount, action: l.signIn) { switchMode(to: .signIn) }
        case .signIn:
            linkRow(l.dontHaveAccount, action: l.signUp) { switchMode(to: .signUp) }
        case .recovery:
            linkRow(l.rememberPassword, action: l.signIn) { switchMode(to: .signIn) }
        }
    }

    // MARK: - Helpers

    private func field<C: View>(_ label: String, @ViewBuilder content: () -> C) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label).font(.system(size: 14, weight: .medium, design: .rounded)).foregroundColor(MochiTheme.textSecondary)
            content()
        }
    }

    private func linkRow(_ text: String, action label: String, _ action: @escaping () -> Void) -> some View {
        HStack(spacing: 4) {
            Text(text).font(.system(size: 14, design: .rounded)).foregroundColor(MochiTheme.textSecondary)
            Button(label, action: action).font(.system(size: 14, weight: .semibold, design: .rounded)).foregroundColor(MochiTheme.primary)
        }
    }

    private func switchMode(to newMode: AuthMode) {
        withAnimation(.spring(response: 0.44, dampingFraction: 0.84)) {
            mode = newMode
            recoverySubmitted = false
            authService.errorMessage = nil
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AuthService())
        .environmentObject(FirestoreService())
}

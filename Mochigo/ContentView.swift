//
//  ContentView.swift
//  Mochigo
//
//  Created by Munise Ozen on 2026/03/19.
//

import SwiftUI

enum AuthMode: CaseIterable {
    case signUp, signIn, recovery
}

struct ContentView: View {
    @State private var mode: AuthMode = .signUp
    @State private var language: AppLanguage = .ja
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var recoverySubmitted = false

    private var l: L10n { L10n(lang: language) }

    private var expression: MochiCharacter.MochiExpression {
        switch mode {
        case .signUp: return .happy
        case .signIn: return .excited
        case .recovery: return .thinking
        }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                AuthHeaderView(
                    expression: expression,
                    language: $language,
                    subtitle: l.subtitle
                )

                // Animated form content
                VStack(spacing: 24) {
                    // Title
                    Group {
                        switch mode {
                        case .signUp:
                            EmptyView()
                        case .signIn:
                            Text(l.welcomeBack)
                                .font(.system(size: 26, weight: .bold, design: .rounded))
                                .foregroundColor(MochiTheme.textPrimary)
                        case .recovery:
                            VStack(spacing: 8) {
                                Text(l.passwordRecovery)
                                    .font(.system(size: 26, weight: .bold, design: .rounded))
                                    .foregroundColor(MochiTheme.textPrimary)
                                Text(l.recoveryDescription)
                                    .font(.system(size: 15, design: .rounded))
                                    .foregroundColor(MochiTheme.textSecondary)
                                    .multilineTextAlignment(.center)
                            }
                        }
                    }
                    .transition(.opacity.combined(with: .offset(y: 8)))

                    formFields
                        .transition(.opacity.combined(with: .offset(y: 8)))

                    actionButton
                        .transition(.opacity)

                    footerLinks
                        .transition(.opacity)
                }
                .padding(.horizontal, 24)
                .padding(.top, 16)
                .padding(.bottom, 40)
                .animation(.spring(response: 0.45, dampingFraction: 0.85), value: mode)
                .animation(.easeInOut(duration: 0.3), value: language)
            }
        }
        .background(MochiTheme.background)
        .ignoresSafeArea(edges: .top)
    }

    // MARK: - Form Fields

    @ViewBuilder
    private var formFields: some View {
        switch mode {
        case .signUp:
            VStack(spacing: 16) {
                fieldLabel(l.email) {
                    MochiTextField(placeholder: "you@example.com", text: $email, icon: "envelope")
                }
                fieldLabel(l.password) {
                    MochiTextField(placeholder: "••••••••", text: $password, isSecure: true, icon: "lock")
                }
                fieldLabel(l.confirmPassword) {
                    MochiTextField(placeholder: "••••••••", text: $confirmPassword, isSecure: true, icon: "lock")
                }
            }

        case .signIn:
            VStack(spacing: 16) {
                fieldLabel(l.email) {
                    MochiTextField(placeholder: "you@example.com", text: $email, icon: "envelope")
                }
                fieldLabel(l.password) {
                    MochiTextField(placeholder: "••••••••", text: $password, isSecure: true, icon: "lock")
                }
            }

        case .recovery:
            if recoverySubmitted {
                VStack(spacing: 16) {
                    Image(systemName: "envelope.badge.shield.half.filled")
                        .font(.system(size: 48))
                        .foregroundColor(MochiTheme.primary)

                    Text(l.checkEmail)
                        .font(.system(size: 20, weight: .semibold, design: .rounded))
                        .foregroundColor(MochiTheme.textPrimary)

                    Text(l.recoverySentTo(email))
                        .font(.system(size: 14, design: .rounded))
                        .foregroundColor(MochiTheme.textSecondary)
                        .multilineTextAlignment(.center)
                }
                .padding(.vertical, 8)
            } else {
                fieldLabel(l.email) {
                    MochiTextField(placeholder: "you@example.com", text: $email, icon: "envelope")
                }
            }
        }
    }

    // MARK: - Action Button

    @ViewBuilder
    private var actionButton: some View {
        switch mode {
        case .signUp:
            VStack(spacing: 16) {
                MochiButton(title: l.signUp) {
                    // ここに処理
                }
            }

        case .signIn:
            VStack(spacing: 16) {
                MochiButton(title: l.signIn) { }
                Button(l.forgotPassword) {
                    switchMode(to: .recovery)
                }
                .font(.system(size: 14, design: .rounded))
                .foregroundColor(MochiTheme.textSecondary)
            }

        case .recovery:
            if recoverySubmitted {
                MochiButton(title: l.backToSignIn) {
                    recoverySubmitted = false
                    switchMode(to: .signIn)
                }
            } else {
                MochiButton(title: l.recover) {
                    withAnimation(.spring(response: 0.4)) {
                        recoverySubmitted = true
                    }
                }
            }
        }
    }

    // MARK: - Footer Links

    @ViewBuilder
    private var footerLinks: some View {
        switch mode {
        case .signUp:
            HStack(spacing: 4) {
                Text(l.alreadyHaveAccount)
                    .font(.system(size: 14, design: .rounded))
                    .foregroundColor(MochiTheme.textSecondary)
                Button(l.signIn) { switchMode(to: .signIn) }
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                    .foregroundColor(MochiTheme.primary)
            }

        case .signIn:
            HStack(spacing: 4) {
                Text(l.dontHaveAccount)
                    .font(.system(size: 14, design: .rounded))
                    .foregroundColor(MochiTheme.textSecondary)
                Button(l.signUp) { switchMode(to: .signUp) }
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                    .foregroundColor(MochiTheme.primary)
            }

        case .recovery:
            HStack(spacing: 4) {
                Text(l.rememberPassword)
                    .font(.system(size: 14, design: .rounded))
                    .foregroundColor(MochiTheme.textSecondary)
                Button(l.signIn) { switchMode(to: .signIn) }
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                    .foregroundColor(MochiTheme.primary)
            }
        }
    }

    // MARK: - Helpers

    private func fieldLabel<Content: View>(_ label: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundColor(MochiTheme.textSecondary)
            content()
        }
    }

    private func switchMode(to newMode: AuthMode) {
        withAnimation(.spring(response: 0.45, dampingFraction: 0.85)) {
            mode = newMode
            recoverySubmitted = false
        }
    }
}

#Preview {
    ContentView()
}

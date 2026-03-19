//
//  Localization.swift
//  Mochigo
//
//  Created by Munise Ozen on 2026/03/19.
//

import SwiftUI

enum AppLanguage: String, CaseIterable {
    case ja = "日本語"
    case en = "English"
    case tr = "Türkçe"

    var code: String {
        switch self {
        case .ja: return "JP"
        case .en: return "EN"
        case .tr: return "TR"
        }
    }
}

struct L10n {
    let lang: AppLanguage

    // Header
    var subtitle: String {
        switch lang {
        case .ja: return "言語をかんたんに学ぼう"
        case .en: return "Learn languages easily"
        case .tr: return "Dilleri kolayca öğren"
        }
    }

    // Auth titles
    var welcomeBack: String {
        switch lang {
        case .ja: return "おかえりなさい！"
        case .en: return "Welcome back!"
        case .tr: return "Tekrar hoş geldin!"
        }
    }

    var passwordRecovery: String {
        switch lang {
        case .ja: return "パスワード復旧"
        case .en: return "Password recovery"
        case .tr: return "Şifre kurtarma"
        }
    }

    var recoveryDescription: String {
        switch lang {
        case .ja: return "登録時に使用したメールアドレスを入力してください。"
        case .en: return "Enter the email you used during registration."
        case .tr: return "Kayıt sırasında kullandığınız e-postayı girin."
        }
    }

    // Field labels
    var email: String {
        switch lang {
        case .ja: return "メールアドレス"
        case .en: return "E-mail"
        case .tr: return "E-posta"
        }
    }

    var password: String {
        switch lang {
        case .ja: return "パスワード"
        case .en: return "Password"
        case .tr: return "Şifre"
        }
    }

    var confirmPassword: String {
        switch lang {
        case .ja: return "パスワード確認"
        case .en: return "Confirm Password"
        case .tr: return "Şifre onayı"
        }
    }

    // Buttons
    var signUp: String {
        switch lang {
        case .ja: return "新規登録"
        case .en: return "Sign up"
        case .tr: return "Kayıt ol"
        }
    }

    var signIn: String {
        switch lang {
        case .ja: return "ログイン"
        case .en: return "Sign in"
        case .tr: return "Giriş yap"
        }
    }

    var recover: String {
        switch lang {
        case .ja: return "復旧する"
        case .en: return "Recover"
        case .tr: return "Kurtar"
        }
    }

    var backToSignIn: String {
        switch lang {
        case .ja: return "ログインに戻る"
        case .en: return "Back to Sign in"
        case .tr: return "Girişe dön"
        }
    }

    // Footer links
    var alreadyHaveAccount: String {
        switch lang {
        case .ja: return "アカウントをお持ちですか？"
        case .en: return "Already have an account?"
        case .tr: return "Zaten hesabınız var mı?"
        }
    }

    var dontHaveAccount: String {
        switch lang {
        case .ja: return "アカウントをお持ちでないですか？"
        case .en: return "Don't have an account?"
        case .tr: return "Hesabınız yok mu?"
        }
    }

    var forgotPassword: String {
        switch lang {
        case .ja: return "パスワードを忘れましたか？"
        case .en: return "Forgot your password?"
        case .tr: return "Şifrenizi mi unuttunuz?"
        }
    }

    var rememberPassword: String {
        switch lang {
        case .ja: return "パスワードを思い出しましたか？"
        case .en: return "Remember your password?"
        case .tr: return "Şifrenizi hatırladınız mı?"
        }
    }

    // Recovery success
    var checkEmail: String {
        switch lang {
        case .ja: return "メールを確認してください！"
        case .en: return "Check your email!"
        case .tr: return "E-postanızı kontrol edin!"
        }
    }

    func recoverySentTo(_ email: String) -> String {
        switch lang {
        case .ja: return "復旧リンクを\n\(email)\nに送信しました"
        case .en: return "We've sent a recovery link to\n\(email)"
        case .tr: return "Kurtarma bağlantısını\n\(email)\nadresine gönderdik"
        }
    }
}

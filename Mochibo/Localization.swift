import SwiftUI

enum AppLanguage: String, CaseIterable {
    case ja = "日本語"
    case en = "English"
    case tr = "Türkçe"

    var code: String {
        switch self {
        case .ja: "JP"
        case .en: "EN"
        case .tr: "TR"
        }
    }
}

struct L10n {
    let lang: AppLanguage

    var subtitle: String {
        switch lang {
        case .ja: "言語をかんたんに学ぼう"
        case .en: "Learn languages easily"
        case .tr: "Dilleri kolayca öğren"
        }
    }

    var welcomeBack: String {
        switch lang {
        case .ja: "おかえりなさい！"
        case .en: "Welcome back!"
        case .tr: "Tekrar hoş geldin!"
        }
    }

    var passwordRecovery: String {
        switch lang {
        case .ja: "パスワード復旧"
        case .en: "Password recovery"
        case .tr: "Şifre kurtarma"
        }
    }

    var recoveryDescription: String {
        switch lang {
        case .ja: "登録時に使用したメールアドレスを入力してください。"
        case .en: "Enter the email you used during registration."
        case .tr: "Kayıt sırasında kullandığınız e-postayı girin."
        }
    }

    var email: String {
        switch lang {
        case .ja: "メールアドレス"
        case .en: "E-mail"
        case .tr: "E-posta"
        }
    }

    var password: String {
        switch lang {
        case .ja: "パスワード"
        case .en: "Password"
        case .tr: "Şifre"
        }
    }

    var confirmPassword: String {
        switch lang {
        case .ja: "パスワード確認"
        case .en: "Confirm Password"
        case .tr: "Şifre onayı"
        }
    }

    var signUp: String {
        switch lang {
        case .ja: "新規登録"
        case .en: "Sign up"
        case .tr: "Kayıt ol"
        }
    }

    var signIn: String {
        switch lang {
        case .ja: "ログイン"
        case .en: "Sign in"
        case .tr: "Giriş yap"
        }
    }

    var recover: String {
        switch lang {
        case .ja: "復旧する"
        case .en: "Recover"
        case .tr: "Kurtar"
        }
    }

    var backToSignIn: String {
        switch lang {
        case .ja: "ログインに戻る"
        case .en: "Back to Sign in"
        case .tr: "Girişe dön"
        }
    }

    var alreadyHaveAccount: String {
        switch lang {
        case .ja: "アカウントをお持ちですか？"
        case .en: "Already have an account?"
        case .tr: "Zaten hesabınız var mı?"
        }
    }

    var dontHaveAccount: String {
        switch lang {
        case .ja: "アカウントをお持ちでないですか？"
        case .en: "Don't have an account?"
        case .tr: "Hesabınız yok mu?"
        }
    }

    var forgotPassword: String {
        switch lang {
        case .ja: "パスワードを忘れましたか？"
        case .en: "Forgot your password?"
        case .tr: "Şifrenizi mi unuttunuz?"
        }
    }

    var rememberPassword: String {
        switch lang {
        case .ja: "パスワードを思い出しましたか？"
        case .en: "Remember your password?"
        case .tr: "Şifrenizi hatırladınız mı?"
        }
    }

    var checkEmail: String {
        switch lang {
        case .ja: "メールを確認してください！"
        case .en: "Check your email!"
        case .tr: "E-postanızı kontrol edin!"
        }
    }

    func recoverySentTo(_ email: String) -> String {
        switch lang {
        case .ja: "復旧リンクを\n\(email)\nに送信しました"
        case .en: "We've sent a recovery link to\n\(email)"
        case .tr: "Kurtarma bağlantısını\n\(email)\nadresine gönderdik"
        }
    }
}

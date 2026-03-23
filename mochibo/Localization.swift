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

    // MARK: - Tabs

    var tabHome: String {
        switch lang {
        case .ja: "ホーム"
        case .en: "Home"
        case .tr: "Ana Sayfa"
        }
    }

    var tabTraining: String {
        switch lang {
        case .ja: "トレーニング"
        case .en: "Training"
        case .tr: "Antrenman"
        }
    }

    var tabConversation: String {
        switch lang {
        case .ja: "会話"
        case .en: "Conversation"
        case .tr: "Konuşma"
        }
    }

    var tabMyPhrases: String {
        switch lang {
        case .ja: "単語帳"
        case .en: "Vocabulary"
        case .tr: "Kelime Defteri"
        }
    }

    var tabProfile: String {
        switch lang {
        case .ja: "プロフィール"
        case .en: "Profile"
        case .tr: "Profil"
        }
    }

    // MARK: - Books

    var bookAdd: String {
        switch lang {
        case .ja: "単語帳を作成"
        case .en: "New Book"
        case .tr: "Yeni Defter"
        }
    }

    var bookAddTitle: String {
        switch lang {
        case .ja: "単語帳を作成"
        case .en: "Create Book"
        case .tr: "Defter Oluştur"
        }
    }

    var bookName: String {
        switch lang {
        case .ja: "単語帳の名前"
        case .en: "Book Name"
        case .tr: "Defter Adı"
        }
    }

    var bookNamePlaceholder: String {
        switch lang {
        case .ja: "例: 日常生活"
        case .en: "e.g. Daily Life"
        case .tr: "örn. Günlük Yaşam"
        }
    }

    var bookIcon: String {
        switch lang {
        case .ja: "アイコン"
        case .en: "Icon"
        case .tr: "İkon"
        }
    }

    var bookEmptyTitle: String {
        switch lang {
        case .ja: "まだ単語帳がありません"
        case .en: "No vocabulary books yet"
        case .tr: "Henüz kelime defteri yok"
        }
    }

    var bookEmptyDescription: String {
        switch lang {
        case .ja: "場面や種類ごとに\n単語帳を作ってみましょう！"
        case .en: "Create vocabulary books\nfor different topics!"
        case .tr: "Farklı konular için\nkelime defterleri oluşturun!"
        }
    }

    var bookAddFirst: String {
        switch lang {
        case .ja: "最初の単語帳を作成"
        case .en: "Create your first book"
        case .tr: "İlk defterinizi oluşturun"
        }
    }

    func wordCount(_ count: Int) -> String {
        switch lang {
        case .ja: "\(count)語"
        case .en: "\(count) words"
        case .tr: "\(count) kelime"
        }
    }

    // MARK: - Phrases

    var phraseAdd: String {
        switch lang {
        case .ja: "追加"
        case .en: "Add"
        case .tr: "Ekle"
        }
    }

    func phraseCount(_ count: Int) -> String {
        switch lang {
        case .ja: "\(count)フレーズ"
        case .en: "\(count) phrases"
        case .tr: "\(count) ifade"
        }
    }

    var phraseOriginal: String {
        switch lang {
        case .ja: "ことば・フレーズ"
        case .en: "Word / Phrase"
        case .tr: "Kelime / İfade"
        }
    }

    var phraseOriginalPlaceholder: String {
        switch lang {
        case .ja: "例: ありがとう"
        case .en: "e.g. Thank you"
        case .tr: "örn. Teşekkürler"
        }
    }

    var phraseTranslation: String {
        switch lang {
        case .ja: "翻訳"
        case .en: "Translation"
        case .tr: "Çeviri"
        }
    }

    var phraseTranslationPlaceholder: String {
        switch lang {
        case .ja: "例: Thank you"
        case .en: "e.g. ありがとう"
        case .tr: "örn. Thank you"
        }
    }

    var phraseSave: String {
        switch lang {
        case .ja: "登録する"
        case .en: "Save"
        case .tr: "Kaydet"
        }
    }

    var phraseCancel: String {
        switch lang {
        case .ja: "キャンセル"
        case .en: "Cancel"
        case .tr: "İptal"
        }
    }

    var phraseAddTitle: String {
        switch lang {
        case .ja: "フレーズを追加"
        case .en: "Add Phrase"
        case .tr: "İfade Ekle"
        }
    }

    var phraseEmptyTitle: String {
        switch lang {
        case .ja: "まだフレーズがありません"
        case .en: "No phrases yet"
        case .tr: "Henüz ifade yok"
        }
    }

    var phraseEmptyDescription: String {
        switch lang {
        case .ja: "覚えたい言葉やフレーズを\n自由に追加してみましょう！"
        case .en: "Add words and phrases\nyou want to remember!"
        case .tr: "Hatırlamak istediğiniz\nkelime ve ifadeleri ekleyin!"
        }
    }

    var phraseAddFirst: String {
        switch lang {
        case .ja: "最初のフレーズを追加"
        case .en: "Add your first phrase"
        case .tr: "İlk ifadenizi ekleyin"
        }
    }

    // MARK: - Practice

    var practiceTitle: String {
        switch lang {
        case .ja: "練習"
        case .en: "Practice"
        case .tr: "Pratik"
        }
    }

    var practiceStart: String {
        switch lang {
        case .ja: "練習する"
        case .en: "Practice"
        case .tr: "Pratik Yap"
        }
    }

    var practiceTapToReveal: String {
        switch lang {
        case .ja: "タップして答えを見る"
        case .en: "Tap to reveal"
        case .tr: "Cevabı görmek için dokun"
        }
    }

    var practiceRemembered: String {
        switch lang {
        case .ja: "覚えた"
        case .en: "Got it"
        case .tr: "Bildim"
        }
    }

    var practiceAgain: String {
        switch lang {
        case .ja: "もう一回"
        case .en: "Again"
        case .tr: "Tekrar"
        }
    }

    var practiceComplete: String {
        switch lang {
        case .ja: "練習完了！"
        case .en: "Practice complete!"
        case .tr: "Pratik tamamlandı!"
        }
    }

    func practiceScore(_ remembered: Int, _ total: Int) -> String {
        switch lang {
        case .ja: "\(total)問中\(remembered)問覚えました"
        case .en: "Remembered \(remembered) out of \(total)"
        case .tr: "\(total) ifadeden \(remembered) tanesini bildiniz"
        }
    }

    var practiceClose: String {
        switch lang {
        case .ja: "閉じる"
        case .en: "Close"
        case .tr: "Kapat"
        }
    }

    // MARK: - Auth Errors

    var passwordMismatch: String {
        switch lang {
        case .ja: "パスワードが一致しません"
        case .en: "Passwords do not match"
        case .tr: "Şifreler eşleşmiyor"
        }
    }

    // MARK: - Profile

    var signOutButton: String {
        switch lang {
        case .ja: "ログアウト"
        case .en: "Sign out"
        case .tr: "Çıkış yap"
        }
    }
}

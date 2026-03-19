# Mochigo - プロジェクトルール

言語学習アプリ「Mochigo」（餅＋語）の開発ガイドライン。

## プロジェクト構成

```
Mochigo/
├── MochigoApp.swift          # @main エントリーポイント
├── ContentView.swift          # メインビュー（画面ルーティング）
├── Theme.swift                # カラーテーマ（Assets参照）
├── Localization.swift         # 多言語対応（日本語/English/Türkçe）
├── MochiCharacter.swift       # 餅キャラクター（SwiftUI Shape描画）
├── Components/                # 再利用可能なUIコンポーネント
│   ├── MochiButton.swift
│   └── MochiTextField.swift
├── Views/                     # 画面・機能ごとのビュー
│   └── AuthHeaderView.swift
└── Assets.xcassets/           # カラーアセット
    ├── Primary.colorset/
    ├── PrimaryDark.colorset/
    ├── PrimaryLight.colorset/
    ├── Accent.colorset/
    ├── Background.colorset/
    ├── TextPrimary.colorset/
    ├── TextSecondary.colorset/
    ├── MochiBody.colorset/
    └── MochiCheek.colorset/
```

## UIルール

### スペーシング（最重要）

**全ての margin, padding, spacing, cornerRadius は必ず4の倍数にすること。**

```
4   - テキスト間の小さな隙間
8   - 要素間の小スペース、ラベルとフィールドの間
12  - アイコンとテキストの間、テキストフィールド内部のvertical padding
16  - フォームフィールド間、ボタン内部padding
20  - ヘッダー要素のpadding
24  - メインコンテンツの水平padding、セクション間spacing
40  - 大きなvertical padding（コンテンツ下部）
```

**使ってはいけない値:** 5, 6, 7, 9, 10, 11, 13, 14, 15, 17, 18, 19 など

### cornerRadius

- テキストフィールド: `12`
- ボタン: `16`
- カプセル型: `.clipShape(Capsule())`

### フォント

常に `.rounded` デザインを使用。

```swift
.font(.system(size: 42, weight: .bold, design: .rounded))   // アプリタイトル
.font(.system(size: 26, weight: .bold, design: .rounded))   // 画面タイトル
.font(.system(size: 20, weight: .semibold, design: .rounded)) // サブタイトル
.font(.system(size: 16, weight: .semibold, design: .rounded)) // ボタン
.font(.system(size: 14, weight: .medium, design: .rounded))   // ラベル、リンク
.font(.system(size: 12, design: .rounded))                     // 注意書き
```

## カラーテーマ

全てのカラーは `Assets.xcassets` に定義し、`Theme.swift` で `Color("Name")` として参照する。
コード内で直接 `Color(red:green:blue:)` は使わない。

```swift
MochiTheme.primary        // 抹茶グリーン（メインカラー）
MochiTheme.primaryDark    // ダークグリーン（グラデーション用）
MochiTheme.primaryLight   // ライトグリーン（グラデーション用）
MochiTheme.background     // クリーム色（背景）
MochiTheme.textPrimary    // ダークグレー（メインテキスト）
MochiTheme.textSecondary  // グレー（サブテキスト）
MochiTheme.mochiBody      // 餅ボディ色
MochiTheme.mochiCheek     // ピンク（ほっぺ）
```

## コンポーネント設計

### 命名規則

- ブランドコンポーネント: `Mochi` プレフィックス（`MochiButton`, `MochiTextField`）
- ビュー: 機能名＋`View`（`AuthHeaderView`, `ContentView`）
- カスタムシェイプ: 名前＋`Shape`（`WaveShape`, `LeafShape`）

### コード構成

```swift
struct ComponentName: View {
    // Public properties (let, var with defaults)
    // @Binding properties
    // @State private properties
    // @FocusState private properties

    // MARK: - Body
    var body: some View { ... }

    // MARK: - Section Name
    @ViewBuilder private var sectionName: some View { ... }

    // MARK: - Helpers
    private func helperName() { ... }
}

#Preview { ... }
```

## アニメーション

### Spring（画面内遷移・インタラクション）

```swift
.animation(.spring(response: 0.4, dampingFraction: 0.85), value: state)
```

- `response`: 0.3〜0.5（自然な速さ）
- `dampingFraction`: 0.7〜0.85（軽いバウンス）

### Transition（要素の出入り）

```swift
.transition(.opacity)                                    // シンプル
.transition(.opacity.combined(with: .offset(y: 8)))     // テキスト変更
```

## 多言語対応

`Localization.swift` に `L10n` struct で全テキストを集約。Apple標準の `.strings` ファイルは使わない。

```swift
private var l: L10n { L10n(lang: language) }
Text(l.signUp)  // 現在の言語で表示
```

対応言語: 日本語（デフォルト）、English、Türkçe

## ビルド

```bash
xcodebuild -project Mochigo.xcodeproj -scheme Mochigo \
  -destination 'platform=iOS Simulator,id=7EBCC9CD-0D72-4EB6-BEAC-9CE74981C60D' build
```

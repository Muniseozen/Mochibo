import SwiftUI

enum MochiTheme {
    static let primary = Color("Primary")
    static let primaryDark = Color("PrimaryDark")
    static let primaryLight = Color("PrimaryLight")
    static let accent = Color("Accent")
    static let background = Color("Background")
    static let textPrimary = Color("TextPrimary")
    static let textSecondary = Color("TextSecondary")
    static let mochiBody = Color("MochiBody")
    static let mochiCheek = Color("MochiCheek")

    static let headerGradient = LinearGradient(
        colors: [primary, primaryLight, primaryLight.opacity(0.7)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}

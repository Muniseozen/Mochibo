import SwiftUI

enum MochiTheme {
    static let primary = Color("Primary")
    static let primaryDark = Color("PrimaryDark")
    static let primaryLight = Color("PrimaryLight")
    static let backgroundWhite = Color("White")
    static let backgroundGray = Color("ExtraLightGray")
    static let textPrimary = Color("TextPrimary")
    static let textSecondary = Color("TextSecondary")
    static let mochiBody = Color("MochiBody")
    static let mochiCheek = Color("MochiCheek")
    static let white = Color("White")
    static let lightGray = Color("LightGray")

    static let headerGradient = LinearGradient(
        stops: [
            .init(color: primaryLight, location: 0.0),
            .init(color: primary, location: 0.3),
            .init(color: primaryDark, location: 0.5),
            .init(color: primary, location: 0.7),
            .init(color: primaryLight, location: 1.0)
        ],
        startPoint: .leading,
        endPoint: .trailing
    )
}

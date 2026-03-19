//
//  Theme.swift
//  Mochigo
//
//  Created by Munise Ozen on 2026/03/19.
//

import SwiftUI

enum MochiTheme {
    // All colors loaded from Assets.xcassets
    static let primary = Color("Primary")
    static let primaryDark = Color("PrimaryDark")
    static let primaryLight = Color("PrimaryLight")
    static let accent = Color("Accent")
    static let background = Color("Background")
    static let textPrimary = Color("TextPrimary")
    static let textSecondary = Color("TextSecondary")
    static let mochiBody = Color("MochiBody")
    static let mochiCheek = Color("MochiCheek")

    // Gradient for header
    static let headerGradient = LinearGradient(
        colors: [primaryDark, primary, primaryLight],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}

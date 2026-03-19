//
//  MochiButton.swift
//  Mochigo
//
//  Created by Munise Ozen on 2026/03/19.
//

import SwiftUI

struct MochiButton: View {
    let title: String
    var style: ButtonStyle = .primary
    let action: () -> Void

    enum ButtonStyle {
        case primary, secondary
    }

    @State private var isPressed = false

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 16, weight: .semibold, design: .rounded))
                .foregroundColor(style == .primary ? .white : MochiTheme.primary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(style == .primary ? MochiTheme.primary : Color.clear)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(style == .secondary ? MochiTheme.primary : Color.clear, lineWidth: 2)
                )
        }
        .scaleEffect(isPressed ? 0.97 : 1.0)
        .animation(.spring(response: 0.3), value: isPressed)
    }
}

#Preview {
    VStack(spacing: 16) {
        MochiButton(title: "Sign up", action: {})
        MochiButton(title: "Sign in", style: .secondary, action: {})
    }
    .padding()
}

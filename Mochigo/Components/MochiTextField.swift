//
//  MochiTextField.swift
//  Mochigo
//
//  Created by Munise Ozen on 2026/03/19.
//

import SwiftUI

struct MochiTextField: View {
    let placeholder: String
    @Binding var text: String
    var isSecure: Bool = false
    var icon: String? = nil

    @FocusState private var isFocused: Bool
    @State private var showPassword = false

    var body: some View {
        HStack(spacing: 12) {
            if isSecure && !showPassword {
                SecureField(placeholder, text: $text)
                    .focused($isFocused)
            } else {
                TextField(placeholder, text: $text)
                    .focused($isFocused)
                    .autocapitalization(.none)
                    .keyboardType(isSecure ? .default : (placeholder.contains("mail") ? .emailAddress : .default))
            }

            if let icon = icon {
                if isSecure {
                    Button {
                        showPassword.toggle()
                    } label: {
                        Image(systemName: showPassword ? "lock.open" : "lock")
                            .foregroundColor(isFocused ? MochiTheme.primary : MochiTheme.textSecondary)
                            .frame(width: 20)
                            .contentTransition(.symbolEffect(.replace))
                    }
                } else {
                    Image(systemName: icon)
                        .foregroundColor(isFocused ? MochiTheme.primary : MochiTheme.textSecondary)
                        .frame(width: 20)
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 16)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.white)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(isFocused ? MochiTheme.primary : Color.gray.opacity(0.2), lineWidth: isFocused ? 2 : 1)
        )
    }
}

#Preview {
    VStack(spacing: 16) {
        MochiTextField(placeholder: "you@example.com", text: .constant(""), icon: "envelope")
        MochiTextField(placeholder: "Password", text: .constant(""), isSecure: true, icon: "lock")
    }
    .padding()
    .background(MochiTheme.background)
}

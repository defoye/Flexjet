//
//  LoginView.swift
//  Flexjet
//
//  Created by Ernie DeFoy on 11/16/25.
//

import SwiftUI
import UIKit

struct LoginView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var isSecure: Bool = true
    @State private var isLoading: Bool = false
    private var didLogin: () -> Void
    private var flexjetAPI: FlexjetAPISignIn
    
    init(flexjetAPI: FlexjetAPISignIn, didLogin: @escaping () -> Void) {
        self.flexjetAPI = flexjetAPI
        self.didLogin = didLogin
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Title
            Text("Flexjet")
                .font(.system(size: 34, weight: .bold))
                .padding(.horizontal)
                .padding(.top, 24)

            // Card with inputs
            VStack(spacing: 14) {
                LabeledTextField(title: "Email", text: $email, placeholder: "name@example.com", keyboard: .emailAddress)

                LabeledTextField(title: "Password", text: $password, placeholder: "••••••••", keyboard: .default, isSecure: true)
                
                PrimaryButton(title: "Sign In", systemImage: "lock.fill", isLoading: isLoading, action: signIn)
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(.background)
                    .shadow(color: Color.black.opacity(0.06), radius: 12, y: 6)
            )
            .padding(.horizontal)

            Spacer()
        }
        .background(Color(.systemGroupedBackground))
    }

    private func signIn() {
        guard !email.isEmpty, !password.isEmpty else { return }
        isLoading = true

        Task {
            defer { isLoading = false }
            do {
                try await flexjetAPI.signIn(username: email, password: password)
                didLogin()
            } catch {
                print("Sign-in failed: \(error)")
            }
        }
    }
}

#Preview {
    LoginView(flexjetAPI: FlexjetAPI(sessionManager: SessionManager()), didLogin: {})
}

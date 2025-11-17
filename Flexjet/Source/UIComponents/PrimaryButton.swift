//
//  PrimaryButton.swift
//  Flexjet
//
//  Created by Ernie DeFoy on 11/16/25.
//

import SwiftUI

public struct PrimaryButton: View {
    private let title: String
    private let systemImage: String?
    private let isLoading: Bool
    private let action: () -> Void

    public init(title: String, systemImage: String? = nil, isLoading: Bool = false, action: @escaping () -> Void) {
        self.title = title
        self.systemImage = systemImage
        self.isLoading = isLoading
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            HStack {
                if isLoading {
                    ProgressView().tint(.white)
                } else {
                    if let systemImage = systemImage {
                        Image(systemName: systemImage)
                    }
                    Text(title).fontWeight(.semibold)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .foregroundStyle(.white)
            .background(Color.darkRed)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
        .buttonStyle(.plain)
        .disabled(isLoading)
    }
}

#Preview("PrimaryButton States") {
    VStack(spacing: 16) {
        PrimaryButton(title: "Sign In", systemImage: "lock.fill") { }
        PrimaryButton(title: "Loading", systemImage: "lock.fill", isLoading: true) { }
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}

//
//  TabButton.swift
//  Flexjet
//
//  Created by Ernie DeFoy on 11/16/25.
//

import SwiftUI

struct TabButton: View {
    let icon: String
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: icon)
                    .symbolVariant(isSelected ? .fill : .none)
                    .font(.system(size: 24))
                Text(title)
                    .font(.footnote)
                    .fontWeight(isSelected ? .semibold : .regular)
            }
            .foregroundStyle(isSelected ? .white : .secondary)
            .padding(.vertical, 10)
            .frame(maxWidth: .infinity)
            .background(
                Group {
                    if isSelected {
                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                            .fill(Color.darkRed)
                    } else {
                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                            .fill(.ultraThinMaterial)
                            .opacity(0.7)
                    }
                }
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    Group {
        TabButton(icon: "airplane", title: "Flights", isSelected: true) { }
        TabButton(icon: "airplane", title: "Flights", isSelected: false) { }
    }
}

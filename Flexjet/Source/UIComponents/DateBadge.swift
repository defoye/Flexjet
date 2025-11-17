//
//  DateBadge.swift
//  Flexjet
//
//  Created by Ernie DeFoy on 11/16/25.
//

import SwiftUI

struct DateBadge: View {
    let month: String
    let day: String

    var body: some View {
        VStack(spacing: 2) {
            Text(month)
                .font(.caption2.weight(.black))
                .foregroundStyle(Color(red: 0.64, green: 0.12, blue: 0.12))
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(
                    RoundedRectangle(cornerRadius: 6, style: .continuous)
                        .fill(Color(red: 0.98, green: 0.93, blue: 0.93))
                )
            Text(day)
                .font(.title2.weight(.bold))
                .foregroundStyle(.primary)
        }
        .frame(width: 56)
    }
}

#Preview {
    DateBadge(month: "Nov", day: "3")
}

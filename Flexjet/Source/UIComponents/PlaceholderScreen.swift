//
//  PlaceholderScreen.swift
//  Flexjet
//
//  Created by Ernie DeFoy on 11/16/25.
//

import SwiftUI

struct PlaceholderScreen: View {
    let title: String
    var body: some View {
        VStack(spacing: 16) {
            Text(title).font(.largeTitle.bold())
            Text("This is a placeholder screen.")
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground))
    }
}

#Preview {
    PlaceholderScreen(title: "Title")
}

//
//  ContentView.swift
//  Flexjet
//
//  Created by Ernie DeFoy on 11/16/25.
//

import SwiftUI

// MARK: - Root Tab
struct RootTabView: View {
    @State private var selectedTab: Tab = .flights

    enum Tab: Hashable { case flights, chat, contracts, profile }
    
    private var flexjetAPI: FlexjetAPIFetchFlights
    
    init(flexjetAPI: FlexjetAPIFetchFlights) {
        self.flexjetAPI = flexjetAPI
    }

    var body: some View {
        VStack(spacing: 0) {
            switch selectedTab {
            case .flights: FlightsScreen(flexjetAPI: flexjetAPI)
            case .chat: PlaceholderScreen(title: "Chat")
            case .contracts: PlaceholderScreen(title: "Contracts")
            case .profile: PlaceholderScreen(title: "Profile")
            }
            CustomTabBar(selection: $selectedTab)
                .background(.ultraThinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
                .padding(.horizontal, 12)
                .padding(.bottom, 8)
                .shadow(color: Color.black.opacity(0.08), radius: 12, y: 4)
        }
        .background(Color(.systemGroupedBackground))
        .ignoresSafeArea(edges: .bottom)
    }
}

private struct CustomTabBar: View {
    @Binding var selection: RootTabView.Tab

    var body: some View {
        HStack(spacing: 8) {
            TabButton(icon: "airplane", title: "Flights", isSelected: selection == .flights) { selection = .flights }
            TabButton(icon: "bubble.left.and.bubble.right", title: "Chat", isSelected: selection == .chat) { selection = .chat }
            TabButton(icon: "signature", title: "Contracts", isSelected: selection == .contracts) { selection = .contracts }
            TabButton(icon: "person", title: "Profile", isSelected: selection == .profile) { selection = .profile }
        }
        .padding(10)
    }
}

#Preview {
    RootTabView(flexjetAPI: MockFlexjetAPI())
}

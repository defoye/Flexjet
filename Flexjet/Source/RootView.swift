//
//  RootView.swift
//  Flexjet
//
//  Created by Ernie DeFoy on 11/16/25.
//

import SwiftUI

struct RootView: View {
    @ObservedObject private var coordinator: AppCoordinator
    private var sessionManager: SessionManager
    
    private var flexjetAPI: FlexjetAPIProtocol {
        FlexjetAPI(sessionManager: sessionManager)
    }
    
    init(coordinator: AppCoordinator, sessionManager: SessionManager) {
        self.coordinator = coordinator
        self.sessionManager = sessionManager
    }

    var body: some View {
        Group {
            switch coordinator.route {
            case .login:
                LoginView(flexjetAPI: flexjetAPI) {
                    coordinator.didSignIn()
                }
            case .main:
                RootTabView(flexjetAPI: flexjetAPI)
            }
        }
        .onAppear {
            sessionManager.restoreSession()
            if sessionManager.isAuthenticated {
                coordinator.didSignIn()
            }
        }
    }
}

#Preview {
    RootView(coordinator: AppCoordinator(), sessionManager: SessionManager())
        .environmentObject(AppCoordinator())
}


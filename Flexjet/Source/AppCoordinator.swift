//
//  AppCoordinator.swift
//  Flexjet
//
//  Created by Ernie DeFoy on 11/16/25.
//

import SwiftUI
import Combine

@MainActor
final class AppCoordinator: ObservableObject {
    enum Route {
        case login
        case main
    }

    @Published var route: Route = .login

    func didSignIn() {
        route = .main
    }

    func signOut() {
        route = .login
    }
}


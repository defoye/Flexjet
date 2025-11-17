//
//  FlexjetApp.swift
//  Flexjet
//
//  Created by Ernie DeFoy on 11/16/25.
//

import SwiftUI

@main
struct FlexjetApp: App {

    var body: some Scene {
        WindowGroup {
            RootView(coordinator: AppCoordinator(), sessionManager: SessionManager())
        }
    }
}

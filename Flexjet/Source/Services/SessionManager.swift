//
//  SessionManager.swift
//  Flexjet
//
//  Created by Ernie DeFoy on 11/16/25.
//

import Foundation
import Combine
import Security

final class SessionManager: ObservableObject {
    @Published private(set) var isAuthenticated: Bool = false
    private(set) var authToken: String?

    func restoreSession() {
        if let data = Keychain.load(), let token = String(data: data, encoding: .utf8) {
            authToken = token
            isAuthenticated = true
        } else {
            authToken = nil
            isAuthenticated = false
        }
    }

    func updateToken(_ token: String) {
        let saved = Keychain.save(Data(token.utf8))
        if saved {
            authToken = token
            isAuthenticated = true
        } else {
            authToken = nil
            isAuthenticated = false
        }
    }
}

private enum Keychain {
    private static let key = "authToken"
    private static var service: String { Bundle.main.bundleIdentifier ?? "Flexjet" }
    
    static func save(_ value: Data) -> Bool {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecAttrService as String: service,
            kSecValueData as String: value,
            kSecAttrAccessible as String: kSecAttrAccessibleAfterFirstUnlock
        ]

        // Delete any existing item first
        SecItemDelete(query as CFDictionary)

        let status = SecItemAdd(query as CFDictionary, nil)
        return status == errSecSuccess
    }

    static func load() -> Data? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecAttrService as String: service,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]

        var item: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &item)
        guard status == errSecSuccess, let data = item as? Data else { return nil }
        return data
    }
}

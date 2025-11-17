//
//  FlexjetAPI.swift
//  Flexjet
//
//  Created by Ernie DeFoy on 11/16/25.
//

import Foundation

protocol FlexjetAPISignIn {
    func signIn(username: String, password: String) async throws
}

protocol FlexjetAPIFetchFlights {
    func getFlights() async throws -> [Flight]
}

protocol FlexjetAPIProtocol: FlexjetAPISignIn, FlexjetAPIFetchFlights { }

class FlexjetAPI: FlexjetAPIProtocol {    

    private var sessionManager: SessionManager
    private let urlSession: URLSession

    private let endpoint = "https://v0-simple-authentication-api.vercel.app/"

    init(sessionManager: SessionManager, urlSession: URLSession = .shared) {
        self.sessionManager = sessionManager
        self.urlSession = urlSession
    }

    private struct SignInRequest: Codable {
        let username: String
        let password: String
    }

    enum APIError: Error {
        case invalidURL
        case encodingFailed
        case decodingFailed(Error)
        case missingToken
        case badStatus(code: Int)
    }

    func signIn(username: String, password: String) async throws {
        guard let url = URL(string: endpoint + "api/signIn") else {
            throw APIError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"

        let body = SignInRequest(username: username, password: password)
        do {
            request.httpBody = try JSONEncoder().encode(body)
        } catch {
            throw APIError.encodingFailed
        }

        let data = try await perform(request)
        do {
            let decodedData = try JSONDecoder().decode(FlexjetAPISignInResponse.self, from: data)
            sessionManager.updateToken(decodedData.token)
        } catch {
            throw APIError.decodingFailed(error)
        }
    }

    func getFlights() async throws -> [Flight] {
        guard let token = sessionManager.authToken, !token.isEmpty else {
            throw APIError.missingToken
        }
        guard let url = URL(string: endpoint + "api/flights") else {
            throw APIError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")

        let data = try await perform(request)
        do {
            return try JSONDecoder().decode(FlexjetAPIFlightResponse.self, from: data)
        } catch {
            throw APIError.decodingFailed(error)
        }
    }

    private func perform(_ request: URLRequest) async throws -> Data {
        let (data, response) = try await urlSession.data(for: request)
        if let http = response as? HTTPURLResponse, !(200...299).contains(http.statusCode) {
            throw APIError.badStatus(code: http.statusCode)
        }
        return data
    }
}

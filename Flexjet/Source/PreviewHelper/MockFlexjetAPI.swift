//
//  MockFlexjetAPI.swift
//  Flexjet
//
//  Created by Ernie DeFoy on 11/16/25.
//

import Foundation

struct MockFlexjetAPI: FlexjetAPIFetchFlights {
    func getFlights() async throws -> [Flight] {
        try await Task.sleep(nanoseconds: 3_000_000_000) // 1 second
        
        let url = Bundle.main.url(forResource: "mockFlightData", withExtension: "json")!
        let jsonData = try! Data(contentsOf: url)

        return try! JSONDecoder().decode([Flight].self, from: jsonData)
    }
}

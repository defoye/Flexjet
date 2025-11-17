//
//  FlightScreenData.swift
//  Flexjet
//
//  Created by Ernie DeFoy on 11/16/25.
//

import Foundation

struct FlightScreenData {
    let upcomingFlights: [FlightData]
    let pastFlights: [FlightData]
}

extension FlightScreenData {
    static let empty = FlightScreenData(upcomingFlights: [], pastFlights: [])
}

// Adapter used by UI components
struct FlightData: Identifiable {
    let id: String
    let month: String
    let day: String
    let route: String
    let timeRange: String
    let showCheckIn: Bool
    let isUpcoming: Bool
}

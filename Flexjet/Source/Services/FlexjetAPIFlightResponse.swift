//
//  FlexjetAPIFlightResponse.swift
//  Flexjet
//
//  Created by Ernie DeFoy on 11/16/25.
//

import Foundation

typealias FlexjetAPIFlightResponse = [Flight]

struct Flight: Codable {
    let origin: String
    let destination: String
    let id: String
    let price: Int
    let destinationIata: String
    let arrival: Date
    let tailNumber: String
    let originIata: String
    let tripNumber: String
    let flightNumber: String?
    let departure: Date

    private enum CodingKeys: String, CodingKey {
        case origin
        case destination
        case id
        case price
        case destinationIata
        case arrival
        case tailNumber
        case originIata
        case tripNumber
        case flightNumber
        case departure
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        origin = try container.decode(String.self, forKey: .origin)
        destination = try container.decode(String.self, forKey: .destination)
        id = try container.decode(String.self, forKey: .id)
        price = try container.decode(Int.self, forKey: .price)
        destinationIata = try container.decode(String.self, forKey: .destinationIata)
        tailNumber = try container.decode(String.self, forKey: .tailNumber)
        originIata = try container.decode(String.self, forKey: .originIata)
        tripNumber = try container.decode(String.self, forKey: .tripNumber)
        flightNumber = try container.decodeIfPresent(String.self, forKey: .flightNumber)

        // Parse dates from backend strings using ISO8601 with optional fractional seconds
        let arrivalString = try container.decode(String.self, forKey: .arrival)
        let departureString = try container.decode(String.self, forKey: .departure)
        arrival = try Flight.decodeISO8601(arrivalString)
        departure = try Flight.decodeISO8601(departureString)
    }

    // MARK: - ISO8601 helpers
    private static func decodeISO8601(_ string: String) throws -> Date {
        if let date = iso8601WithFractional.date(from: string) ?? iso8601NoFractional.date(from: string) {
            return date
        }
        throw DecodingError.dataCorrupted(.init(codingPath: [], debugDescription: "Invalid ISO8601 date: \(string)"))
    }

    private static func iso8601String(from date: Date) -> String {
        iso8601WithFractional.string(from: date)
    }

    private static let iso8601WithFractional: ISO8601DateFormatter = {
        let f = ISO8601DateFormatter()
        f.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return f
    }()

    private static let iso8601NoFractional: ISO8601DateFormatter = {
        let f = ISO8601DateFormatter()
        f.formatOptions = [.withInternetDateTime]
        return f
    }()
}

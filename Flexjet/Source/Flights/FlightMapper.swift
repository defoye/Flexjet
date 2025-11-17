import Foundation

@MainActor
struct FlightMapper {
    static func map(_ flights: [Flight]) -> FlightScreenData {
        let upcoming = flights
            .filter { $0.departure > Date() }
            .sorted(by: { $0.departure < $1.departure })
            .map(mapFlight)
        let past = flights
            .filter { $0.departure < Date() }
            .sorted(by: { $0.departure > $1.departure })
            .map(mapFlight)
        
        return FlightScreenData(upcomingFlights: upcoming, pastFlights: past)
    }
    
    private static func mapFlight(_ flight: Flight) -> FlightData {
        var calendar = Calendar.current
        calendar.timeZone = .current

        let timeFormatter = DateFormatter()
        timeFormatter.timeStyle = .short
        timeFormatter.timeZone = .current

        let month = calendar.shortMonthSymbols[calendar.component(.month, from: flight.departure) - 1].uppercased()
        let day = String(format: "%02d", calendar.component(.day, from: flight.departure))

        let depTime = timeFormatter.string(from: flight.departure)
        let arrTime = timeFormatter.string(from: flight.arrival)
        let isUpcoming = flight.departure > Date()

        return FlightData(
            id: flight.id,
            month: month,
            day: day,
            route: "\(flight.origin) to \(flight.destination)",
            timeRange: "\(depTime) - \(arrTime)",
            showCheckIn: isUpcoming ? calendar.isDateInToday(flight.departure) : false,
            isUpcoming: isUpcoming
        )
    }
}

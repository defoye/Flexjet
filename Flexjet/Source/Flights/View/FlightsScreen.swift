//
//  FlightsScreen.swift
//  Flexjet
//
//  Created by Ernie DeFoy on 11/16/25.
//

import SwiftUI

struct FlightsScreen: View {
    @State private var segment: Segment = .upcoming
    @State private var flightData: FlightScreenData = .empty
    @State private var isLoading: Bool = false
    @State private var errorMessage: String?

    private var flights: [FlightData] {
        switch segment {
        case .upcoming:
            return flightData.upcomingFlights
        case .past:
            return flightData.pastFlights
        }
    }

    enum Segment: String, CaseIterable { case upcoming = "Upcoming", past = "Past" }
    
    private var flexjetAPI: FlexjetAPIFetchFlights
    
    init(flexjetAPI: FlexjetAPIFetchFlights) {
        self.flexjetAPI = flexjetAPI
    }

    private func loadFlights() async {
        isLoading = true
        defer { isLoading = false }
        do {
            let backendFlights = try await flexjetAPI.getFlights()
            self.flightData = FlightMapper.map(backendFlights)
            errorMessage = nil
        } catch {
            errorMessage = "Failed to load flights. Please try again."
            print("Error loading flights: \(error)")
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Title row
                    HStack(alignment: .center) {
                        Text("Flights")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundStyle(.primary)
                        Spacer()
                        Button {
                            // add action
                        } label: {
                            Image(systemName: "plus")
                                .font(.title3.weight(.semibold))
                                .foregroundStyle(.white)
                                .padding(10)
                                .background(Color(red: 0.64, green: 0.12, blue: 0.12))
                                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                        }
                        .accessibilityLabel("Add Flight")
                    }
                    .padding(.horizontal)
                    // Segmented control look
                    Picker("Flights Segment", selection: $segment) {
                        ForEach(Segment.allCases, id: \.self) { seg in
                            Text(seg.rawValue).tag(seg)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)

                    // Cards
                    VStack(spacing: 16) {
                        if let errorMessage {
                            Text(errorMessage)
                                .foregroundStyle(.red)
                                .padding(.horizontal)
                        } else if isLoading && flights.isEmpty {
                            HStack {
                                Spacer()
                                ProgressView("Loading flights…")
                                    .padding(.horizontal)
                                Spacer()
                            }
                        } else {
                            ForEach(flights) { flight in
                                FlightCard(flight: flight)
                                    .padding(.horizontal)
                            }
                            Spacer(minLength: 24)
                        }
                    }
                    .task { await loadFlights() }
                }
                .padding(.top, 8)
            }
            .scrollIndicators(.hidden)
            .background(Color(.systemGroupedBackground))
        }
    }
}

#Preview {
    FlightsScreen(flexjetAPI: MockFlexjetAPI())
}


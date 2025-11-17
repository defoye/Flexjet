//
//  FlightCard.swift
//  Flexjet
//
//  Created by Ernie DeFoy on 11/16/25.
//

import SwiftUI

struct FlightCard: View {
    let flight: FlightData

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 12) {
                DateBadge(month: flight.month, day: flight.day)
                VStack(alignment: .leading, spacing: 4) {
                    Text(flight.route)
                        .font(.headline.weight(.semibold))
                        .foregroundStyle(.primary)
                    Text(flight.timeRange)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer()
            }

            if flight.showCheckIn {
                Button {
                    // TODO
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "line.3.horizontal.decrease.circle")
                            .imageScale(.medium)
                        Text("Check In")
                            .fontWeight(.semibold)
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color(red: 0.64, green: 0.12, blue: 0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                }
                .buttonStyle(.plain)
                .padding(.top, 4)
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(.background)
                .shadow(color: Color.black.opacity(0.06), radius: 12, y: 6)
        )
    }
}

#Preview {
    let mockData = FlightData(id: "id1", month: "Nov", day: "16", route: "New York to London", timeRange: "6:00 PM - 7:00 AM", showCheckIn: true, isUpcoming: true)
    FlightCard(flight: mockData)
}

//
//  CalendarView.swift
//  VibeCheck
//
//  Created by Tvisha Nadgir on 8/11/26.
//

import SwiftUI

struct CalendarView: View {
    let vibes: [DailyVibe]

    private let calendar = Calendar.current
    private let today = Date()
    private let columns = Array(repeating: GridItem(.flexible()), count: 7)

    private var monthDates: [Date?] {
        guard let monthInterval = calendar.dateInterval(of: .month, for: today),
              let firstWeekInterval = calendar.dateInterval(of: .weekOfMonth, for: monthInterval.start) else {
            return []
        }

        var dates: [Date?] = []
        var current = firstWeekInterval.start
        while current < monthInterval.end {
            if current < monthInterval.start {
                dates.append(nil)
            } else {
                dates.append(current)
            }
            current = calendar.date(byAdding: .day, value: 1, to: current)!
        }
        return dates
    }

    private func vibe(for date: Date) -> DailyVibe? {
        vibes.first { calendar.isDate($0.date, inSameDayAs: date) }
    }

    var body: some View {
        VStack(spacing: 12) {
            Text(today, format: .dateTime.month(.wide).year())
                .font(.headline)

            LazyVGrid(columns: columns, spacing: 8) {
                ForEach(calendar.shortWeekdaySymbols, id: \.self) { symbol in
                    Text(symbol)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                ForEach(Array(monthDates.enumerated()), id: \.offset) { _, date in
                    if let date {
                        DayCell(date: date, vibe: vibe(for: date))
                    } else {
                        Color.clear
                    }
                }
            }
        }
    }
}

private struct DayCell: View {
    let date: Date
    let vibe: DailyVibe?

    private var calendar: Calendar { Calendar.current }

    private var emoji: String {
        guard let vibe else { return "" }
        return vibe.isHappy ? "😄" : "😢"
    }

    var body: some View {
        VStack(spacing: 2) {
            Text("\(calendar.component(.day, from: date))")
                .font(.caption2)
                .foregroundStyle(.secondary)
            Text(emoji)
                .font(.title3)
                .frame(height: 20)
        }
        .frame(maxWidth: .infinity, minHeight: 44)
        .background(calendar.isDateInToday(date) ? Color.accentColor.opacity(0.15) : Color.clear)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

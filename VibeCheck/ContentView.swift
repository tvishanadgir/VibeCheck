//
//  ContentView.swift
//  VibeCheck
//
//  Created by Tvisha Nadgir on 8/11/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Query(sort: \DailyVibe.date) private var vibes: [DailyVibe]
    @State private var path: [SurveyRoute] = []

    var body: some View {
        NavigationStack(path: $path) {
            VStack(spacing: 24) {
                Text(Date(), format: .dateTime.month(.wide).day().year())
                    .font(.title.bold())
                    .multilineTextAlignment(.center)
                    .padding(.top, 24)

                Button("Answer Today's Survey") {
                    path.append(.survey)
                }
                .buttonStyle(.borderedProminent)

                CalendarView(vibes: vibes)
                    .padding(.horizontal)

                Spacer()
            }
            .padding(.horizontal)
            .navigationDestination(for: SurveyRoute.self) { route in
                switch route {
                case .survey:
                    SurveyView(path: $path)
                case .result(let answers):
                    ResultView(path: $path, answers: answers)
                }
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: DailyVibe.self, inMemory: true)
}

//
//  ResultView.swift
//  VibeCheck
//
//  Created by Tvisha Nadgir on 8/11/26.
//

import SwiftUI
import SwiftData

struct ResultView: View {
    @Environment(\.modelContext) private var modelContext
    @Binding var path: [SurveyRoute]
    @Query private var allVibes: [DailyVibe]

    let answers: [Bool]

    private var isHappy: Bool {
        answers.filter { $0 }.count >= 3
    }

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Text(isHappy ? "😄" : "😢")
                .font(.system(size: 100))

            Text(isHappy ? "You're feeling Happy today!" : "You're feeling Sad today.")
                .font(.title2.bold())

            Spacer()

            Button("Done") {
                path = []
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .navigationTitle("Your Vibe")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .onAppear(perform: saveVibe)
    }

    private func saveVibe() {
        let calendar = Calendar.current
        let today = Date()
        if let existing = allVibes.first(where: { calendar.isDate($0.date, inSameDayAs: today) }) {
            existing.isHappy = isHappy
            existing.answers = answers
        } else {
            let vibe = DailyVibe(date: today, isHappy: isHappy, answers: answers)
            modelContext.insert(vibe)
        }
    }
}

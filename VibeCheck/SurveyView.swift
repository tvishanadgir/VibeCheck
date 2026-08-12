//
//  SurveyView.swift
//  VibeCheck
//
//  Created by Tvisha Nadgir on 8/11/26.
//

import SwiftUI

struct SurveyView: View {
    @Binding var path: [SurveyRoute]

    private let questions = [
        "Did you eat today?",
        "Have you exercised today?",
        "Have you met any friends today?",
        "Do you have work today?",
        "Do you have any fun plans for the day?"
    ]

    @State private var answers: [Bool?] = Array(repeating: nil, count: 5)
    @State private var currentIndex = 0

    private var isLastQuestion: Bool {
        currentIndex == questions.count - 1
    }

    var body: some View {
        VStack(spacing: 32) {
            Text("Question \(currentIndex + 1) of \(questions.count)")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Text(questions[currentIndex])
                .font(.title2.bold())
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            HStack(spacing: 20) {
                Button("Yes") {
                    answers[currentIndex] = true
                }
                .buttonStyle(.bordered)
                .tint(answers[currentIndex] == true ? .green : .gray)

                Button("No") {
                    answers[currentIndex] = false
                }
                .buttonStyle(.bordered)
                .tint(answers[currentIndex] == false ? .red : .gray)
            }

            Button(isLastQuestion ? "Submit" : "Next Question") {
                if isLastQuestion {
                    path.append(.result(answers.map { $0 ?? false }))
                } else {
                    currentIndex += 1
                }
            }
            .buttonStyle(.borderedProminent)
            .disabled(answers[currentIndex] == nil)

            Spacer()
        }
        .padding()
        .navigationTitle("Today's Survey")
        .navigationBarTitleDisplayMode(.inline)
    }
}

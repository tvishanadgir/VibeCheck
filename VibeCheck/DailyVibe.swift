//
//  DailyVibe.swift
//  VibeCheck
//
//  Created by Tvisha Nadgir on 8/11/26.
//

import Foundation
import SwiftData

@Model
final class DailyVibe {
    var date: Date
    var isHappy: Bool
    var answers: [Bool]

    init(date: Date, isHappy: Bool, answers: [Bool]) {
        self.date = date
        self.isHappy = isHappy
        self.answers = answers
    }
}

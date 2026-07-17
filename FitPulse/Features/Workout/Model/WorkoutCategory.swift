//
//  WorkoutCategory.swift
//  FitPulse
//
//  Created by Apple Orchard on 13/07/2026.
//

import Foundation

enum WorkoutCategory: String, CaseIterable, Identifiable, Codable {

    case all
    case chest
    case back
    case legs
    case biceps
    case triceps
    case shoulders
    case cardio
    case yoga
    case fullBody
    case abs
    var id: String {
        rawValue
    }
}

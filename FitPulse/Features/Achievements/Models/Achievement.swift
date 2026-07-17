

//  Achievement.swift
//  FitPulse
//

import Foundation

struct Achievement: Identifiable {

    let id = UUID()

    let title: String

    let description: String

    let icon: String

    let color: String

    var isUnlocked: Bool

}

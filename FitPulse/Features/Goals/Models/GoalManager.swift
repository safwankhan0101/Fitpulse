//
//  GoalManager.swift
///
//  GoalManager.swift
//  FitPulse
//

import Foundation
import SwiftUI
import Combine


final class GoalManager: ObservableObject {

    static let shared = GoalManager()

    @Published var goal: Goal = .default

    private let key = "goal_data"

    private init() {

        load()

    }

    // MARK: Save

    func save(_ goal: Goal) {

        self.goal = goal

        guard let data = try? JSONEncoder().encode(goal) else {

            return

        }

        UserDefaults.standard.set(data, forKey: key)

    }

    // MARK: Load

    func load() {

        guard

            let data = UserDefaults.standard.data(forKey: key),

            let goal = try? JSONDecoder().decode(
                Goal.self,
                from: data
            )

        else {

            self.goal = .default

            return

        }

        self.goal = goal

    }

}

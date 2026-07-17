//
//  WorkoutPlanData.swift
//  FitPulse
//
//  Created by Apple Orchard on 13/07/2026.
//

import Foundation


struct WorkoutPlanData {

    static let plans: [WorkoutPlan] = [

        WorkoutPlan(

            name: "Beginner Full Body",

            description: "Perfect for beginners",

            image: "fullBody_Workout",

            duration: 20,

            difficulty: .beginner,

            exercises: [

                WorkoutData.exercises[0],

                WorkoutData.exercises[1],

                WorkoutData.exercises[2],

                WorkoutData.exercises[3]

            ]

        ),

        WorkoutPlan(

            name: "Chest Builder",

            description: "Grow your chest muscles",

            image: "chest1",

            duration: 25,

            difficulty: .intermediate,

            exercises: [

                WorkoutData.exercises[0],

                WorkoutData.exercises[4],

                WorkoutData.exercises[5]

            ]

        ),

        WorkoutPlan(

            name: "Leg Day",

            description: "Powerful lower body workout",

            image: "squat1",

            duration: 30,

            difficulty: .intermediate,

            exercises: [

                WorkoutData.exercises[6],

                WorkoutData.exercises[7],

                WorkoutData.exercises[8]

            ]

        )

    ]

}

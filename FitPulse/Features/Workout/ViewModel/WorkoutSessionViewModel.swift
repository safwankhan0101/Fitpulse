//
//  WorkoutSessionViewModel.swift
//  FitPulse
//

import Foundation
import SwiftUI
import Combine


@MainActor
final class WorkoutSessionViewModel: ObservableObject {
    
    // MARK: - Workout
    
    @Published var exercises: [WorkoutExercise]
    // MARK: - Current Exercise Index
    
    @Published var currentExerciseIndex = 0
    // MARK: - Sets
    
    @Published var currentSet: Int = 1
    @Published var totalSets: Int
    @Published var totalTime: Int
    // MARK: - Timer
    
    @Published var timeRemaining: Int
    @Published var isPaused = false
    @Published var isWorkoutFinished = false
    @Published var isResting = false
    @Published var restTime = 30
    
    private var timer: Timer?
    private var restTimer: Timer?
    
    // MARK: - Init
    
    init(exercises: [WorkoutExercise]) {
        
        self.exercises = exercises
        
        let firstExercise = exercises.first!
        
        self.totalSets = firstExercise.sets
        timeRemaining = firstExercise.timerPerSet
        totalTime = firstExercise.timerPerSet
    }
    // MARK: - Workout Summary

    var totalCalories: Int {

        exercises.reduce(0) { total, exercise in
            total + (exercise.calories * exercise.sets)
        }

    }

    var totalDuration: Int {

        exercises.reduce(0) { total, exercise in
            total + (exercise.timerPerSet * exercise.sets)
        } / 60

    }
    // MARK: - Current Exercise
    
    var currentExercise: WorkoutExercise {
        
        exercises[currentExerciseIndex]
        
    }
    
    // MARK: - Timer Progress
    
    var progress: Double {
        
        guard totalTime > 0 else {
            
            return 0
            
        }
        
        return Double(timeRemaining) / Double(totalTime)
        
    }
    
    var formattedTime: String {
        
        let minutes = timeRemaining / 60
        let seconds = timeRemaining % 60
        
        return String(format: "%02d:%02d", minutes, seconds)
        
    }
    
    // MARK: - Start Timer
    
    func startTimer() {
        
        timer?.invalidate()
        
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            
            guard let self = self else { return }
            
            if self.isPaused {
                
                return
                
            }
            
            if self.timeRemaining > 0 {
                
                self.timeRemaining -= 1
                
            } else {
                
                self.startRestTimer()
                
            }
            
        }
        
    }
    
    // MARK: - Pause / Resume
    
    func togglePause() {
        
        isPaused.toggle()
        
    }
    
    // MARK: - Restart Current Set
    func restartTimer() {
        
        timeRemaining = totalTime
        
    }
    
    // MARK: - Stop Workout
    
    func stopWorkout() {
        
        isPaused.toggle()
        
    }
    // MARK: - Previous Set
    
    func previousSet() {
        
        guard currentSet > 1 else { return }
        
        currentSet -= 1
        
        timeRemaining = totalTime
        
    }

    // MARK: - FinishWorkout
    
    func finishWorkout() {

        timer?.invalidate()

        WorkoutHistoryManager.shared.saveWorkout(

            WorkoutHistory(
                workoutName: currentExercise.name,
                calories: totalCalories,
                duration: totalDuration,
                exercises: exercises.count
            )

        )

        isWorkoutFinished = true

    }
    
    func nextExercise() {
        
        if currentSet < totalSets {
            
            currentSet += 1
            timeRemaining = currentExercise.timerPerSet
            
        } else {
            
            currentSet = 1
            
            if currentExerciseIndex < exercises.count - 1 {
                
                currentExerciseIndex += 1
                totalSets = currentExercise.sets
                totalTime = currentExercise.timerPerSet
                timeRemaining = totalTime
                
            } else {
                
                finishWorkout()
                
            }
            
        }
        
    }
    func startRestTimer() {
        
        timer?.invalidate()
        
        isResting = true
        
        restTime = 30
        
        restTimer?.invalidate()
        
        restTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            
            guard let self = self else { return }
            
            if self.restTime > 0 {
                
                self.restTime -= 1
                
            } else {
                
                self.restTimer?.invalidate()
                
                self.isResting = false
                
                self.nextExercise()
                
                self.startTimer()
                
            }
            
        }
        
    }
    
    func skipRest() {

        restTimer?.invalidate()

        isResting = false

        nextExercise()

        startTimer()

    }
}

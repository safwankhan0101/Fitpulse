//
//  WorkoutSessionView.swift
//  FitPulse
//

import SwiftUI

struct WorkoutSessionView: View {

    let exercises: [WorkoutExercise]

    @StateObject private var viewModel: WorkoutSessionViewModel
    @Environment(\.dismiss) private var dismiss

    init(exercises: [WorkoutExercise]) {

        self.exercises = exercises

        _viewModel = StateObject(
            wrappedValue: WorkoutSessionViewModel(
                exercises: exercises
            )
        )

    }

    var body: some View {

        ZStack {

            //------------------------------------------------
            // Background
            //------------------------------------------------

            Color.black
                .ignoresSafeArea()

            Circle()
                .fill(Color.green.opacity(0.18))
                .frame(width: 420)
                .blur(radius: 120)
                .offset(x: 180, y: -280)

            Circle()
                .fill(Color.green.opacity(0.08))
                .frame(width: 350)
                .blur(radius: 120)
                .offset(x: -170, y: 250)

            
            if viewModel.isResting {

                RestTimerView(

                    time: String(format: "%02d", viewModel.restTime),

                    nextExercise: viewModel.currentExercise.name,

                    skipAction: {

                        viewModel.skipRest()

                    }

                )

            }
            else {

                VStack {

                    // YOUR CURRENT UI

                }

            }
            //------------------------------------------------
            // Content
            //------------------------------------------------

            VStack(spacing: 35) {

                SessionHeader(
                    title: viewModel.currentExercise.name,
                    current: viewModel.currentSet,
                    total: viewModel.totalSets,
                    backAction: {
                        dismiss()
                    }
                )

                //------------------------------------------------
                // Selectors
                //------------------------------------------------

                HStack(spacing: 20) {

                    SelectorCard(
                        title: "SETS",
                        value: "\(viewModel.totalSets)",
                        minusAction: {

                            if viewModel.totalSets > 1 {

                                viewModel.totalSets -= 1

                            }

                        },
                        plusAction: {

                            viewModel.totalSets += 1

                        }
                    )

                    SelectorCard(
                        title: "TIME",
                        value: viewModel.formattedTime,
                        minusAction: {

                            if viewModel.timeRemaining > 10 {

                                viewModel.timeRemaining -= 5
                                viewModel.totalTime -= 5

                            }

                        },
                        plusAction: {

                            viewModel.timeRemaining += 5
                            viewModel.totalTime += 5

                        }
                    )

                }

                //------------------------------------------------
                // Current Set
                //------------------------------------------------

                Text("SET \(viewModel.currentSet) OF \(viewModel.totalSets)")
                    .font(.title3.bold())
                    .foregroundStyle(.white)

                //------------------------------------------------
                // Timer
                //------------------------------------------------

                CircularTimer(
                    progress: viewModel.progress,
                    time: viewModel.formattedTime
                )

                //------------------------------------------------
                // Remaining Sets
                //------------------------------------------------

                Text("\(viewModel.totalSets - viewModel.currentSet) SETS REMAINING")
                    .font(.headline)
                    .foregroundStyle(.green)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    .background(Color.white.opacity(0.08))
                    .clipShape(Capsule())

                //------------------------------------------------
                // Controls
                //------------------------------------------------

                SessionControls(
                    isPaused: viewModel.isPaused,
                    stopAction: {
                        viewModel.stopWorkout()
                    },
                    restartAction: {
                        viewModel.restartTimer()
                    },
                    nextAction: {
                        viewModel.nextExercise()
                    }
                )

            }
            .padding(20)

        }
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .onAppear {

            viewModel.startTimer()

        }
        .fullScreenCover(
            isPresented: $viewModel.isWorkoutFinished
        ) {

            WorkoutCompleteView(
                totalExercises: viewModel.totalSets,
                totalCalories: viewModel.totalCalories,
                totalDuration: viewModel.totalDuration
            ) {

                viewModel.isWorkoutFinished = false
                dismiss()

            }

        }

    }

}

#Preview {

    WorkoutSessionView(
        exercises: [
            WorkoutExercise(
                name: "Push Up",
                image: "push_up",
                bodyPart: "Upper Body",
                muscle: "Chest",
                equipment: "Body Weight",
                difficulty: .intermediate,
                calories: 120,
                duration: 15,
                instructions: [
                    "Keep your body straight.",
                    "Lower your chest slowly.",
                    "Push back up."
                ],
                category: .chest,
                sets: 3,
                timerPerSet: 30
            )
        ]
    )

}

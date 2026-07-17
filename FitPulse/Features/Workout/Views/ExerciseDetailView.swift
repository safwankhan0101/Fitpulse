

//
//  ExerciseDetailView.swift
//  FitPulse
//

import SwiftUI
import SDWebImageSwiftUI

struct ExerciseDetailView: View {

    let exercise: WorkoutExercise

    var body: some View {

        ZStack {

            //------------------------------------------------
            // Background
            //------------------------------------------------

            LinearGradient(
                colors: [
                    Color(red: 0.12, green: 0.12, blue: 0.13),
                    Color(red: 0.17, green: 0.17, blue: 0.18),
                    Color(red: 0.08, green: 0.08, blue: 0.09)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            Circle()
                .fill(Color.green.opacity(0.18))
                .frame(width: 380)
                .blur(radius: 150)
                .offset(x: 180, y: -220)

            Circle()
                .fill(Color.green.opacity(0.10))
                .frame(width: 300)
                .blur(radius: 140)
                .offset(x: -180, y: 420)

            //------------------------------------------------
            // Content
            //------------------------------------------------

            ScrollView(showsIndicators: false) {

                VStack(alignment: .leading, spacing: 24) {

                    //------------------------------------------------
                    // Hero Image
                    //------------------------------------------------

                    Image(exercise.image)
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity)
                        .frame(height: 300)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 24)
                                .fill(Color.white.opacity(0.05))
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 24)
                                .stroke(Color.green.opacity(0.25), lineWidth: 1)
                        )

                    //------------------------------------------------
                    // Title
                    //------------------------------------------------

                    VStack(alignment: .leading, spacing: 8) {

                        Text(exercise.name)
                            .font(.system(size: 30, weight: .bold))
                            .foregroundStyle(.white)

                        Text(exercise.muscle)
                            .font(.headline)
                            .foregroundStyle(.green)

                    }

                    //------------------------------------------------
                    // Stats
                    //------------------------------------------------

                    HStack(spacing: 16) {

                        DetailStatCard(
                            title: "Calories",
                            value: "\(exercise.calories) kcal",
                            icon: "flame.fill",
                            color: .orange
                        )

                        DetailStatCard(
                            title: "Duration",
                            value: "\(exercise.duration) min",
                            icon: "clock.fill",
                            color: .green
                        )

                    }

                    //------------------------------------------------
                    // Equipment
                    //------------------------------------------------

                    VStack(alignment: .leading, spacing: 12) {

                        Text("Equipment")
                            .font(.title3.bold())
                            .foregroundStyle(.white)

                        Text(exercise.equipment)
                            .foregroundStyle(.gray)
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(
                                RoundedRectangle(cornerRadius: 18)
                                    .fill(Color.white.opacity(0.05))
                            )

                    }

                    //------------------------------------------------
                    // Instructions
                    //------------------------------------------------

                    VStack(alignment: .leading, spacing: 16) {

                        Text("Instructions")
                            .font(.title3.bold())
                            .foregroundStyle(.white)

                        ForEach(exercise.instructions.indices, id: \.self) { index in

                            HStack(alignment: .top, spacing: 12) {

                                Text("\(index + 1)")
                                    .font(.headline.bold())
                                    .foregroundStyle(.black)
                                    .frame(width: 28, height: 28)
                                    .background(Color.green)
                                    .clipShape(Circle())

                                Text(exercise.instructions[index])
                                    .foregroundStyle(.white)

                                Spacer()

                            }
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 18)
                                    .fill(Color.white.opacity(0.05))
                            )

                        }

                    }

                    //------------------------------------------------
                    // Start Workout
                    //------------------------------------------------

                    NavigationLink {

                        WorkoutSessionView(
                            exercises: [exercise]
                        )

                    } label: {

                        Text("Start Workout")
                            .font(.headline.bold())
                            .foregroundStyle(.black)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 18)
                            .background(Color.green)
                            .clipShape(Capsule())
                            .shadow(color: .green.opacity(0.4), radius: 10)

                    }

                }
                .padding()

            }

        }
        .navigationTitle("Exercise")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.hidden, for: .navigationBar)
    }

}

#Preview {

    NavigationStack {

        ExerciseDetailView(
            exercise: WorkoutData.exercises.first!
        )

    }

}

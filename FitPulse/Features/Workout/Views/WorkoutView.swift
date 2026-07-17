




import SwiftUI

struct WorkoutView: View {

    @State private var searchText = ""
    @StateObject private var viewModel = WorkoutViewModel()
    @State private var selectedCategory: WorkoutCategory = .all

    private let columns = [
        GridItem(.flexible())
    ]

    // MARK: - Filtered Exercises

    private var filteredExercises: [WorkoutExercise] {

        var exercises = viewModel.exercises

        if selectedCategory != .all {
            exercises = exercises.filter {
                $0.category == selectedCategory
            }
        }

        if !searchText.isEmpty {
            exercises = exercises.filter {
                $0.name.localizedCaseInsensitiveContains(searchText) ||
                $0.muscle.localizedCaseInsensitiveContains(searchText)
            }
        }

        return exercises
    }
    private var favoriteIDs: Set<UUID> = []
    
    var body: some View {

        NavigationStack {

            ZStack {

                //------------------------------------------------
                // Premium Background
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
                    .fill(Color.green.opacity(0.15))
                    .frame(width: 380)
                    .blur(radius: 150)
                    .offset(x: 180, y: -220)

                //------------------------------------------------
                // Content
                //------------------------------------------------

                ScrollView(showsIndicators: false) {

                    VStack(alignment: .leading, spacing: 24) {

                        //------------------------------------------------
                        // Header
                        //------------------------------------------------
                        HStack {

                            Text("Workout")
                                .font(.system(size: 34, weight: .bold))
                                .foregroundStyle(.white)

                            Spacer()

                            NavigationLink {

                                FavoritesView(viewModel: viewModel)

                            } label: {

                                Image(systemName: "heart.fill")
                                    .font(.title2)
                                    .foregroundStyle(.red)
                                    .frame(width: 44, height: 44)
                                    .background(Color.white.opacity(0.08))
                                    .clipShape(Circle())

                            }

                            NavigationLink {

                                WorkoutHistoryView()

                            } label: {

                                Image(systemName: "clock.arrow.circlepath")
                                    .font(.title2)
                                    .foregroundStyle(.white)
                                    .frame(width: 44, height: 44)
                                    .background(Color.white.opacity(0.08))
                                    .clipShape(Circle())

                            }

                        }

                        

                        //------------------------------------------------
                        // Search
                        //------------------------------------------------

                        TextField("Search exercises...", text: $searchText)
                            .padding(14)
                            .foregroundStyle(.white)
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color.white)
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Color.white.opacity(0.08))
                            )

                        //------------------------------------------------
                        // Categories
                        //------------------------------------------------

                        Text("Categories")
                            .font(.title3.bold())
                            .foregroundStyle(.white)

                        ScrollView(.horizontal, showsIndicators: false) {

                            HStack(spacing: 12) {

                                ForEach(WorkoutCategory.allCases) { category in

                                    WorkoutCategoryCard(
                                        title: category.rawValue,
                                        isSelected: selectedCategory == category
                                    ) {

                                        selectedCategory = category

                                    }

                                }

                            }

                        }
                        //------------------------------------------------
                        // MARK: Workout Plans
                        //------------------------------------------------

                        NavigationLink {

                            WorkoutPlansView()

                        } label: {

                            HStack {

                                VStack(alignment: .leading, spacing: 6) {

                                    Text("Workout Plans")
                                        .font(.headline)
                                        .foregroundStyle(.white)
                                    Text("Start a complete guided workout")
                                        .font(.subheadline)
                                        .foregroundStyle(.white)

                                }

                                Spacer()

                                Image(systemName: "chevron.right")
                                    .foregroundStyle(.green)

                            }
                            .padding()
                            .background(Color.green.opacity(0.1))
                            .clipShape(RoundedRectangle(cornerRadius: 18))

                        }
                        .buttonStyle(.plain)
                        
                        //------------------------------------------------
                        // MARK: Custom Workout
                        //------------------------------------------------

                        NavigationLink {

                            CustomWorkoutView()

                        } label: {

                            HStack {

                                Image(systemName: "plus.circle.fill")
                                    .font(.largeTitle)
                                    .foregroundStyle(.green)

                                VStack(alignment: .leading) {

                                    Text("Custom Workout")
                                        .font(.headline)

                                    Text("Build your own routine")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)

                                }

                                Spacer()

                                Image(systemName: "chevron.right")
                                    .foregroundStyle(.gray)

                            }
                            .padding()
                            .background(Color.white)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                            .shadow(
                                color: .black.opacity(0.05),
                                radius: 8
                            )

                        }
                        .buttonStyle(.plain)
                        //------------------------------------------------
                        // MARK: Workout Reminder
                        //------------------------------------------------

                        NavigationLink {

                            WorkoutReminderView()

                        } label: {

                            HStack {

                                Image(systemName: "bell.fill")
                                    .font(.largeTitle)
                                    .foregroundStyle(.orange)

                                VStack(alignment: .leading, spacing: 4) {

                                    Text("Workout Reminder")
                                        .font(.headline)
                                        .foregroundStyle(.white)

                                    Text("Never miss your workout")
                                        .font(.caption)
                                        .foregroundStyle(.gray)

                                }

                                Spacer()

                                Image(systemName: "chevron.right")
                                    .foregroundStyle(.gray)

                            }
                            .padding()
                            .background(Color.white.opacity(0.08))
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.white.opacity(0.08))
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 20))

                        }
                        .buttonStyle(.plain)
                        //------------------------------------------------
                        // Exercises
                        //------------------------------------------------

                        Text("Exercises")
                            .font(.title3.bold())
                            .foregroundStyle(.white)

                        LazyVGrid(
                            columns: columns,
                            spacing: 16
                        ) {

                            ForEach(filteredExercises) { exercise in

                                NavigationLink {

                                    ExerciseDetailView(
                                        exercise: exercise
                                    )

                                } label: {

                                    ExerciseCard(
                                        exercise: exercise,
                                        favoriteAction: {
                                            viewModel.toggleFavorite(for: exercise)
                                        }
                                    )

                                }
                                .buttonStyle(.plain)

                            }

                        }

                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 30)

                }

            }
            .toolbar(.hidden, for: .navigationBar)

        }

    }

}

#Preview {
    WorkoutView()
}

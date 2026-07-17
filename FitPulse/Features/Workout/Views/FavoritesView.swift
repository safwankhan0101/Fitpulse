


import SwiftUI

struct FavoritesView: View {

    @ObservedObject var viewModel: WorkoutViewModel

    private let columns = [
        GridItem(.flexible())
    ]

    var body: some View {

        NavigationStack {

            Group {

                if viewModel.favoriteExercises.isEmpty {

                    VStack(spacing: 20) {

                        Image(systemName: "heart.slash")
                            .font(.system(size: 70))
                            .foregroundStyle(.gray)

                        Text("No Favorites Yet")
                            .font(.title2.bold())

                        Text("Tap the heart icon to save your favorite exercises.")
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)

                    }

                } else {

                    ScrollView {

                        LazyVGrid(columns: columns, spacing: 16) {

                            ForEach(viewModel.favoriteExercises) { exercise in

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
                        .padding()

                    }

                }

            }
            .navigationTitle("Favorites")

        }

    }

}

#Preview {

    FavoritesView(
        viewModel: WorkoutViewModel()
    )

}

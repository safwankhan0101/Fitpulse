

import Foundation
import Combine

@MainActor
final class WorkoutViewModel: ObservableObject {

    @Published var exercises = WorkoutData.exercises
    var favoriteExercises: [WorkoutExercise] {

        exercises.filter { $0.isFavorite }

    }
    private var favoriteIDs: Set<UUID> = []
    init() {

        favoriteIDs = FavoriteManager.shared.loadFavorites()

        for index in exercises.indices {

            exercises[index].isFavorite =
                favoriteIDs.contains(exercises[index].id)

        }

    }
    
    func toggleFavorite(for exercise: WorkoutExercise) {

        guard let index = exercises.firstIndex(where: {

            $0.id == exercise.id

        }) else {

            return

        }

        exercises[index].isFavorite.toggle()

        if exercises[index].isFavorite {

            favoriteIDs.insert(exercises[index].id)

        } else {

            favoriteIDs.remove(exercises[index].id)

        }

        FavoriteManager.shared.saveFavorites(favoriteIDs)

    }

}

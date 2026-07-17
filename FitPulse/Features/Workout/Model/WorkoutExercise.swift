
import Foundation

struct WorkoutExercise: Identifiable, Hashable, Codable {

    let id: UUID

    let name: String

    let image: String

    let bodyPart: String

    let muscle: String

    let equipment: String

    let difficulty: Difficulty

    let calories: Int

    let duration: Int

    let instructions: [String]

    let category: WorkoutCategory

    var isFavorite: Bool

    var sets: Int

    var timerPerSet: Int

    init(
        id: UUID = UUID(),
        name: String,
        image: String,
        bodyPart: String,
        muscle: String,
        equipment: String,
        difficulty: Difficulty,
        calories: Int,
        duration: Int,
        instructions: [String],
        category: WorkoutCategory,
        isFavorite: Bool = false,
        sets: Int,
        timerPerSet: Int
    ) {

        self.id = id
        self.name = name
        self.image = image
        self.bodyPart = bodyPart
        self.muscle = muscle
        self.equipment = equipment
        self.difficulty = difficulty
        self.calories = calories
        self.duration = duration
        self.instructions = instructions
        self.category = category
        self.isFavorite = isFavorite
        self.sets = sets
        self.timerPerSet = timerPerSet

    }
}

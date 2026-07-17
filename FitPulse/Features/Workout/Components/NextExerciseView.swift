//
import SwiftUI

struct NextExerciseView: View {

    let title: String

    var body: some View {

        Text("Next: \(title)")
            .font(.headline)
            .foregroundStyle(.gray)

    }

}

#Preview {

    NextExerciseView(
        title: "Dumbbell Press"
    )
    .padding()
    .background(Color.black)

}

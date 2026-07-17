import SwiftUI

struct CompleteStatCard: View {

    let title: String
    let value: String

    var body: some View {

        HStack {

            Text(title)

            Spacer()

            Text(value)
                .fontWeight(.bold)

        }
        .padding()
        .background(Color.gray.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 16))

    }

}

#Preview {

    CompleteStatCard(
        title: "Calories",
        value: "320 kcal"
    )

}

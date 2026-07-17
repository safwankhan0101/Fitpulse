import SwiftUI

struct DetailStatCard: View {

    let title: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {

        HStack {

            Image(systemName: icon)
                .foregroundStyle(color)

            VStack(alignment: .leading) {

                Text(title)
                    .font(.caption)
                    .foregroundStyle(.white)
                Text(value)
                    .font(.headline)
                    .foregroundStyle(.white)
            }

        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.gray)
        .clipShape(RoundedRectangle(cornerRadius: 16))

    }

}
#Preview {

    DetailStatCard(
        title: "Calories",
        value: "120 kcal",
        icon: "flame.fill",
        color: .orange
    )

}

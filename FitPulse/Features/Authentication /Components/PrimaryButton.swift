

import SwiftUI

struct PrimaryButton: View {

    let title: String

    var isLoading = false

    var action: () -> Void

    var body: some View {

        Button {

            action()

        } label: {

            ZStack {

                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.green)
                    .frame(height: 55)

                if isLoading {

                    ProgressView()
                        .tint(.white)

                } else {

                    Text(title)
                        .font(.headline)
                        .foregroundStyle(.white)

                }

            }

        }
        .disabled(isLoading)

    }

}

#Preview {

    PrimaryButton(title: "Login") {

    }

}

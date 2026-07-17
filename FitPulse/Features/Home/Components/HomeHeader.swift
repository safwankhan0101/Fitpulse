//
//  HomeHeader.swift
//  FitPulse
//

import SwiftUI
import Kingfisher

struct HomeHeader: View {


    let userName: String
    let profileImageURL: String
    var body: some View {

        HStack {

            VStack(alignment: .leading, spacing: 4) {

                Text("Good Morning,")

                    .font(.title2)
                    .fontWeight(.semibold)

                HStack(spacing: 4) {

                    Text(userName)

                        .font(

                            .system(

                                size: UIScreen.isPad ? 42 :

                                      UIScreen.isSmall ? 28 : 34,

                                weight: .bold

                            )

                        )

                    Text("👋")

                        .font(.title2)

                }

            }

            Spacer()
            AsyncImage(
                url: URL(string: profileImageURL)
            ) { image in

                image
                    .resizable()
                    .scaledToFill()

            } placeholder: {

                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .foregroundStyle(.gray)

            }
            .frame(width: 55, height: 55)
            .clipShape(Circle())

        }

    }

}

#Preview {

    HomeHeader(userName: "", profileImageURL: "")

}

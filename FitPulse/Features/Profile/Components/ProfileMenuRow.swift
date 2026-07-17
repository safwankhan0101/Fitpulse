//
//  ProfileMenuRow.swift
//  FitPulse
//

import SwiftUI

struct ProfileMenuRow: View {

    let title: String

    let icon: String

    let color: Color

    var body: some View {

        HStack {

            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(color)
                .frame(width: 28)

            Text(title)
                .font(.headline)

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundStyle(.gray)

        }
        .padding(.vertical, 16)

    }

}

#Preview {

    ProfileMenuRow(
        title: "Edit Profile",
        icon: "person.crop.circle",
        color: .green
    )

}

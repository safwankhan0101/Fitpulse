
//
//  SettingsRow.swift
//  FitPulse
//

import SwiftUI

struct SettingsRow: View {

    let title: String

    let icon: String

    var body: some View {

        HStack {

            Image(systemName: icon)
                .frame(width: 30)
                .foregroundStyle(.green)

            Text(title)
                .font(.headline)

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundStyle(.gray)

        }
        .padding(.vertical,12)

    }

}

#Preview {

    SettingsRow(
        title: "Privacy Policy",
        icon: "lock.shield.fill"
    )

}

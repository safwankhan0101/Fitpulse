//
//  SessionHeader.swift
//  FitPulse
//
//  Created by Apple Orchard on 13/07/2026.
//

import SwiftUI

struct SessionHeader: View {

    let title: String
    let current: Int
    let total: Int

    var backAction: (() -> Void)?

    var body: some View {

        VStack(spacing: 12) {

            HStack {

                Button {

                    backAction?()

                } label: {

                    Image(systemName: "chevron.left")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(width: 42, height: 42)
                        .background(Color.white.opacity(0.08))
                        .clipShape(Circle())

                }

                Spacer()

                VStack(spacing: 4) {

                    Text(title)
                        .font(.headline)
                        .foregroundStyle(.white)

                    Text("\(current) / \(total)")
                        .foregroundStyle(.gray)

                }

                Spacer()


            }

        }

    }

}

#Preview {

    SessionHeader(
        title: "Push Ups",
        current: 1,
        total: 8
    )

}

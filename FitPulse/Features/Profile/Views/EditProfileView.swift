//
//  EditProfileView.swift
//  FitPulse
//

import SwiftUI
import PhotosUI

struct EditProfileView: View {

    @Environment(\.dismiss) private var dismiss

    @ObservedObject
    private var manager = ProfileManager.shared

    @State private var name = ""
    @State private var email = ""
    @State private var age = ""
    @State private var gender = "Male"
    @State private var height = ""
    @State private var weight = ""

 
    let genders = [
        "Male",
        "Female",
        "Other"
    ]

    var body: some View {

        Form {

            Section("Personal Information") {


           

                TextField(
                    "Name",
                    text: $name
                )

                TextField(
                    "Email",
                    text: $email
                )

                TextField(
                    "Age",
                    text: $age
                )
                .keyboardType(.numberPad)

                Picker(
                    "Gender",
                    selection: $gender
                ) {

                    ForEach(genders, id: \.self) {

                        Text($0)

                    }

                }

                TextField(
                    "Height (cm)",
                    text: $height
                )
                .keyboardType(.decimalPad)

                TextField(
                    "Weight (kg)",
                    text: $weight
                )
                .keyboardType(.decimalPad)

            }

        }
        .navigationTitle("Edit Profile")
        .navigationBarTitleDisplayMode(.inline)

        //------------------------------------------------
        // Save
        //------------------------------------------------

        .toolbar {

            ToolbarItem(placement: .topBarTrailing) {

                Button("Save") {

                    let profile = UserProfile(

                        name: name,
                        email: email,
                        age: Int(age) ?? 0,
                        gender: gender,
                        height: Double(height) ?? 0,
                        weight: Double(weight) ?? 0,
                      
                    )

                    manager.saveProfile(profile)

                    dismiss()

                }

            }

        }

        //------------------------------------------------
        // Load Saved Image
        //------------------------------------------------

        .onAppear {

            let profile = manager.profile

            name = profile.name
            email = profile.email
            age = "\(profile.age)"
            gender = profile.gender
            height = "\(profile.height)"
            weight = "\(profile.weight)"

          

        }

    }

}

#Preview {

    NavigationStack {

        EditProfileView()

    }

}

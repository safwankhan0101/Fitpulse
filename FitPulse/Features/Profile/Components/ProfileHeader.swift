
//  ProfileHeader.swift
//  FitPulse
//

import SwiftUI
import PhotosUI


struct ProfileHeader: View {
    @ObservedObject
    private var manager = ProfileManager.shared
    


    @State private var selectedPhoto: PhotosPickerItem?
    @State private var selectedImage: UIImage?
    var body: some View {

        ZStack(alignment: .bottom) {

            LinearGradient(
                colors: [
                    Color.green,
                    Color.green.opacity(0.75)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .frame(height: 320)

            VStack(spacing: 12) {

                ZStack(alignment: .bottomTrailing) {

                    //------------------------------------------------
                    // Profile Image
                    //------------------------------------------------

                    if let imageData = manager.profile.profileImage,
                       let uiImage = UIImage(data: imageData) {

                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 110, height: 110)
                            .clipShape(Circle())
                            .overlay(
                                Circle()
                                    .stroke(.white, lineWidth: 4)
                            )

                    } else {

                        Image("profile")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 110, height: 110)
                            .clipShape(Circle())
                            .overlay(
                                Circle()
                                    .stroke(.white, lineWidth: 4)
                            )

                    }

                    //------------------------------------------------
                    // Camera Button
                    //------------------------------------------------

                    PhotosPicker(
                        selection: $selectedPhoto,
                        matching: .images
                    ) {

                        ZStack {

                            Circle()
                                .fill(Color.white)
                                .frame(width: 34, height: 34)

                            Image(systemName: "camera.fill")
                                .font(.system(size: 15, weight: .bold))
                                .foregroundStyle(.green)

                        }

                    }

                }

                Text(manager.profile.name)
                    .font(.title.bold())
                    .foregroundStyle(.white)

                Text(manager.profile.email)
                    .foregroundStyle(.white.opacity(0.9))
            }
            .onChange(of: selectedPhoto) { newValue in

                Task {

                    if let data = try? await newValue?.loadTransferable(type: Data.self),
                       let uiImage = UIImage(data: data) {

                        var profile = manager.profile

                        profile.profileImage = data

                        manager.saveProfile(profile)

                        selectedImage = uiImage

                    }

                }

            }
            .padding(.bottom, 80)

            RoundedRectangle(cornerRadius: 35)
                .fill(.white)
                .frame(height: 70)
                .offset(y: 35)

        }

    }

}

#Preview {

    ProfileHeader()

}

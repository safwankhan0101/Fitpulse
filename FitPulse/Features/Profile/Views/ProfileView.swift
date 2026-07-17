//
//  ProfileView.swift
//  FitPulse
//

import SwiftUI

struct ProfileView: View {
    @State private var showLogoutAlert = false
    
    
    var body: some View {

        NavigationStack {

            ZStack(alignment: .top) {

                Color(.systemGroupedBackground)
                    .ignoresSafeArea()

                ScrollView(showsIndicators: false) {

                    VStack(spacing: 0) {

                        //------------------------------------------------
                        // Header
                        //------------------------------------------------

                        ProfileHeader()

                        //------------------------------------------------
                        // Stats
                        //------------------------------------------------

                        HStack {

                            ProfileStatCard(
                                title: "Workouts",
                                value: "128"
                            )

                            Divider()

                            ProfileStatCard(
                                title: "Calories",
                                value: "12,450"
                            )

                            Divider()

                            ProfileStatCard(
                                title: "Streak",
                                value: "15 Days"
                            )

                        }
                        .padding()
                        .background(.white)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 24)
                        )
                        .padding(.horizontal)
                        .offset(y: -45)

                        //------------------------------------------------
                        // Menu
                        //------------------------------------------------

                        VStack(spacing: 0) {

                            NavigationLink {

                                EditProfileView()

                            } label: {

                                ProfileMenuRow(
                                    title: "Edit Profile",
                                    icon: "person.crop.circle",
                                    color: .green
                                )

                            }

                            Divider()

                            NavigationLink {

                                GoalsView()

                            } label: {

                                ProfileMenuRow(
                                    title: "Goals",
                                    icon: "target",
                                    color: .orange
                                )

                            }

                            Divider()

                            NavigationLink {

                                AchievementView()

                            } label: {

                                ProfileMenuRow(
                                    title: "Achievements",
                                    icon: "trophy.fill",
                                    color: .yellow
                                )

                            }

                            Divider()

                            NavigationLink {

                                SettingsView()

                            } label: {

                                ProfileMenuRow(
                                    title: "Settings",
                                    icon: "gearshape.fill",
                                    color: .gray
                                )

                            }

                            Divider()

                            Button {

                                showLogoutAlert = true

                            } label: {

                                ProfileMenuRow(
                                    title: "Logout",
                                    icon: "rectangle.portrait.and.arrow.right",
                                    color: .red
                                )

                            }
                            .buttonStyle(.plain)

                        }
                        .padding(.horizontal)
                        .background(.white)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 24)
                        )
                        .padding(.horizontal)
                        .padding(.top, -20)

                    }

                }

            }
            .alert("Logout", isPresented: $showLogoutAlert) {

                Button("Cancel", role: .cancel) { }

                Button("Logout", role: .destructive) {

                    do {

                        try AuthManager.shared.logout()

                    } catch {

                        print(error.localizedDescription)

                    }

                }

            } message: {

                Text("Are you sure you want to logout?")

            }

        }

    }

}

#Preview {

    ProfileView()

}

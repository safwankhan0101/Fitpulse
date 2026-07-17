//


//
//  RegisterView.swift
//  FitPulse
//

import SwiftUI

struct RegisterView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var viewModel = RegisterViewModel()

    var body: some View {

        NavigationStack {

           

                VStack(spacing: 18) {

                    //------------------------------------------------
                    // Header
                    //------------------------------------------------

                    VStack(spacing: 4) {

                        Text("Create Account")
                            .font(.system(size: 34, weight: .bold))

                        Text("Let's get you started")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                    }
                    .padding(.top, 20)

                    //------------------------------------------------
                    // Profile Image
                    //------------------------------------------------

                    ZStack(alignment: .bottomTrailing) {

                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 120, height: 120)
                            .foregroundStyle(Color.gray.opacity(0.35))

                        Button {

                            // TODO:
                            // Open Image Picker

                        } label: {

                            ZStack {

                                Circle()
                                    .fill(Color.green)
                                    .frame(width: 34, height: 34)

                                Image(systemName: "camera.fill")
                                    .foregroundStyle(.white)
                                    .font(.system(size: 15))

                            }

                        }

                        //------------------------------------------------
                        // MARK: - User Information
                        //------------------------------------------------

                    }

                    AuthTextField(
                        title: "Full Name",
                        placeholder: "Enter your full name",
                        systemImage: "person",
                        text: $viewModel.fullName
                    )

                    AuthTextField(
                        title: "Email",
                        placeholder: "example@gmail.com",
                        systemImage: "envelope",
                        text: $viewModel.email,
                        keyboardType: .emailAddress
                    )

                    PasswordTextField(
                        title: "Password",
                        password: $viewModel.password
                    )

                    PasswordTextField(
                        title: "Confirm Password",
                        password: $viewModel.confirmPassword
                    )
                    
                    //------------------------------------------------
                    // MARK: - Sign Up Button
                    //------------------------------------------------

                    PrimaryButton(
                        title: "Create Account",
                        isLoading: viewModel.isLoading
                    ) {

                        viewModel.register()

                    }
                    .padding(.top, 8)
                    //------------------------------------------------
                    // MARK: - Bottom Navigation
                    //------------------------------------------------

                    HStack(spacing: 4) {

                        Text("Already have an account?")
                            .foregroundStyle(.secondary)

                        Button {

                            dismiss()

                        } label: {

                            Text("Login")
                                .fontWeight(.semibold)
                                .foregroundStyle(.green)

                        }

                    }
                    .font(.subheadline)
                    .padding(.bottom, 30)
                }
                .padding(.horizontal, 24)

            }
            .scrollDismissesKeyboard(.interactively)
            .navigationBarBackButtonHidden(true)
            .toolbar(.hidden, for: .navigationBar)
            
            .alert(
                "Registration Failed",
                isPresented: $viewModel.showAlert
            ) {

                Button("OK", role: .cancel) { }

            } message: {

                Text(viewModel.errorMessage)

            }
        }

    }



#Preview {

    RegisterView()

}


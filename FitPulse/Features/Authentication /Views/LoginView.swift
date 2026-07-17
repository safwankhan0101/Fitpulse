

import SwiftUI

struct LoginView: View {

    @StateObject private var viewModel = LoginViewModel()

    var body: some View {

        NavigationStack {

                VStack(spacing: 30) {

                    VStack(alignment: .leading, spacing: 8) {

                        Text("Welcome Back")
                            .font(.system(size: 34, weight: .bold))

                        Text("Login to continue")
                            .foregroundStyle(.secondary)

                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 20)


                    AuthTextField(
                        title: "Email",
                        placeholder: "Enter your email",
                        systemImage: "envelope",
                        text: $viewModel.email,
                        keyboardType: .emailAddress
                    )

                    //------------------------------------------------
                    // Password
                    //------------------------------------------------

                    PasswordTextField(
                        title: "Password",
                        password: $viewModel.password
                    )

                    HStack {

                        Spacer()

                        NavigationLink {

                            ForgotPasswordView()

                        } label: {

                            Text("Forgot Password?")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundStyle(.green)

                        }

                    }
                    PrimaryButton(
                        title: "Login",
                        isLoading: viewModel.isLoading
                    ) {

                        viewModel.login()

                    }
                    .padding(.top, 8)
                    HStack {

                        Rectangle()
                            .fill(Color.gray.opacity(0.3))
                            .frame(height: 1)

                        Text("OR")
                            .font(.footnote)
                            .foregroundStyle(.secondary)

                        Rectangle()
                            .fill(Color.gray.opacity(0.3))
                            .frame(height: 1)

                    }
                    .padding(.vertical, 10)
                    
                    GoogleButton {

                        viewModel.signInWithGoogle()

                    }
                    
                    
                    HStack(spacing: 4) {

                        Text("Don't have an account?")
                            .foregroundStyle(.secondary)

                        NavigationLink {

                            RegisterView()

                        } label: {

                            Text("Sign Up")
                                .foregroundStyle(.green)
                                .fontWeight(.semibold)

                        }

                    }
                    .font(.subheadline)
                    .padding(.top, 8)
                    .padding(.bottom, 30)
                }
                .padding(.horizontal,24)
                .navigationBarBackButtonHidden(true)
                .toolbar(.hidden, for: .navigationBar)
                .alert(
                    "Login Failed",
                    isPresented: $viewModel.showAlert
                ) {

                    Button("OK", role: .cancel) { }

                } message: {

                    Text(viewModel.errorMessage)

                }
            
            }
           
        }

    }

#Preview {

    LoginView()

}

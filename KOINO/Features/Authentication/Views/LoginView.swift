import SwiftUI

struct LoginView: View {
    @StateObject private var viewModel = LoginViewModel()
    @FocusState private var focusedField: Field?
    @State private var showsNavigationBar = false
    @State private var signedInUser: AuthenticatedUser?
    @State private var token = ""

    private enum Field { case email, password }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: KoinoSpacing.xxl) {
                AuthHeader(title: "Welcome back!", subtitle: "Sign in to reconnect with your community.")

                VStack(spacing: KoinoSpacing.lg) {
                    AuthField(title: "Email address") {
                        TextField("you@example.com", text: $viewModel.email)
                            .foregroundStyle(KoinoColor.onBackground)
                            .textInputAutocapitalization(.never)
                            .keyboardType(.emailAddress)
                            .textContentType(.emailAddress)
                            .focused($focusedField, equals: .email)
                    }

                    AuthField(title: "Password") {
                        HStack {
                            Group {
                                if viewModel.isPasswordVisible {
                                    TextField("Password", text: $viewModel.password)
                                        .foregroundStyle(KoinoColor.onBackground)
                                } else {
                                    SecureField("Password", text: $viewModel.password)
                                        .foregroundStyle(KoinoColor.onBackground)
                                }
                            }
                            .textContentType(.password)
                            .focused($focusedField, equals: .password)

                            Button {
                                viewModel.isPasswordVisible.toggle()
                            } label: {
                                Image(systemName: viewModel.isPasswordVisible ? "eye.slash" : "eye")
                                    .foregroundStyle(KoinoColor.onSurfaceVariant)
                            }
                            .accessibilityLabel(viewModel.isPasswordVisible ? "Hide password" : "Show password")
                        }
                    }

                    HStack {
                        Spacer()
                        NavigationLink("Forgot Password?",
                                       destination: ForgotPasswordView()
                        )
                        .foregroundStyle(KoinoColor.primary)
                    }

                    if let errorMessage = viewModel.errorMessage {
                        AuthValidationMessage(message: errorMessage)
                    }

                    Button {
                        focusedField = nil
                        Task {
                            await viewModel.signIn()
                        
                            if viewModel.isSignedIn,
                               let user = viewModel.signedInUser,
                               let token = viewModel.token {
                                signedInUser = user
                                self.token = token
                                showsNavigationBar = true
                            }
                        
                        }
                    } label: {
                        if viewModel.isLoading {
                            ProgressView().tint(KoinoColor.onPrimary)
                        } else {
                            Text("Log In")
                        }
                    }
                    .navigationDestination(isPresented: $showsNavigationBar){
                        if let user = signedInUser {
                            NavigationBar(user: user, token: token, onLogout: {
                                signedInUser = nil
                                token = ""
                                viewModel.isSignedIn = false
                                showsNavigationBar = false
                            })
                                .navigationBarBackButtonHidden(true)
                        }
                    }
                    .buttonStyle(KoinoPrimaryButtonStyle())
                    .disabled(viewModel.isLoading)
                }

                HStack {
                    Spacer()
                    Text("Don't have an account?")
                        .font(KoinoFont.bodyLarge)
                        .foregroundStyle(KoinoColor.textSecondary)
                    NavigationLink("Sign Up", destination: RegistrationView())
                        .font(KoinoFont.titleMedium)
                        .foregroundStyle(KoinoColor.primary)
                    Spacer()
                }
            }
            .padding(.horizontal, KoinoSpacing.screenHorizontal)
            .padding(.vertical, KoinoSpacing.xxl)
        }
        .background(KoinoColor.background.ignoresSafeArea())
        .navigationTitle("Koino")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .tabBar)
//        .alert("Signed in", isPresented: $viewModel.isSignedIn) {
//            Button("Continue", role: .cancel) { }
//        } message: {
//            Text("Mock login successful. Welcome back to Koino!")
//        }
        .scrollDismissesKeyboard(.interactively)
    }
}

private struct AuthHeader: View {
    let title: String
    let subtitle: String

    var body: some View {
        VStack(alignment: .leading, spacing: KoinoSpacing.sm) {
            Image("GK Logo")
                .resizable()
                .scaledToFit()
                .frame(width: 52, height: 52)
                .padding(.bottom, KoinoSpacing.xxl)

            Text(title)
                .font(KoinoFont.headlineLarge)
                .foregroundStyle(KoinoColor.onBackground)

            Text(subtitle)
                .font(KoinoFont.bodyLarge)
                .foregroundStyle(KoinoColor.textSecondary)
        }
    }
}


#Preview{
    LoginView()
}

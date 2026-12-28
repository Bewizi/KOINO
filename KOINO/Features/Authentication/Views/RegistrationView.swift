import PhotosUI
import SwiftUI

struct RegistrationView: View {
    @StateObject private var viewModel = RegistrationViewModel()
    @FocusState private var focusedField: Field?
    @State private var verificationUser: AuthenticatedUser?
    @State private var processedImage: Image?
    @State private var selectedItem: PhotosPickerItem?
    
    
    private enum Field { case fullName, email, phone, password, confirmation }
    
    @State private var isOn = false
    
    
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: KoinoSpacing.xxl) {
                VStack(alignment: .leading, spacing: KoinoSpacing.sm) {
                    Text("Create your account.")
                        .font(KoinoFont.headlineLarge)
                        .foregroundStyle(KoinoColor.onBackground)
                    Text("Connect with your youth fellowship. Your contact details always stay private.")
                        .font(KoinoFont.bodyMedium)
                        .foregroundStyle(KoinoColor.onSurfaceVariant)
                }
                
                VStack(spacing: KoinoSpacing.sm) {
                    PhotosPicker(selection: $selectedItem) {
                        if let processedImage{
                            processedImage
                                .resizable()
                                .scaledToFill()
                                .frame(maxWidth: .infinity)
                                .frame(height: 150)
                                .clipShape(Circle())
                        }else{
                            
                            VStack{
                                VStack(spacing: KoinoSpacing.sm) {
                                    Image(systemName: "photo.badge.plus")
                                        .font(.system(size: 32, weight: .medium))
                                }
                                .foregroundStyle(KoinoColor.primary)
                                .frame(maxWidth: .infinity)
                                .frame(height: 150)
                                .background(KoinoColor.secondary)
                                .clipShape(Circle())
                                Text("Upload profile photo")
                                    .font(KoinoFont.titleMedium)
                                    .foregroundStyle(KoinoColor.primary)
                            }
                            
                        }
                       
                    }
                    .buttonStyle(.plain)
                    .onChange(of: selectedItem, loadImage)
                
                }
                .frame(maxWidth: .infinity)
                
                VStack(alignment: .leading, spacing: KoinoSpacing.lg) {
                    AuthField(title: "Full name") {
                        TextField("Hannah Kim", text: $viewModel.fullName)
                            .foregroundStyle(KoinoColor.onBackground)
                            .textContentType(.name)
                            .focused($focusedField, equals: .fullName)
                    }
                    
                    AuthField(title: "Email address") {
                        TextField("hannah.kim@gracefellowship.org", text: $viewModel.email)
                            .foregroundStyle(KoinoColor.onBackground)
                            .textInputAutocapitalization(.never)
                            .keyboardType(.emailAddress)
                            .textContentType(.emailAddress)
                            .focused($focusedField, equals: .email)
                    }
                    
                    AuthField(title: "Phone number (Private)") {
                        TextField("(555) 234-8910", text: $viewModel.phoneNumber)
                            .foregroundStyle(KoinoColor.onBackground)
                            .keyboardType(.phonePad)
                            .textContentType(.telephoneNumber)
                            .focused($focusedField, equals: .phone)
                    }
                    
                    Text("Used only for fellowship verification. Never shown to other members.")
                        .font(KoinoFont.bodyMedium)
                        .foregroundStyle(KoinoColor.textSecondary)
                    
                    passwordField(title: "Password", text: $viewModel.password, isVisible: $viewModel.isPasswordVisible, field: .password)
                    passwordField(title: "Re-enter your password", text: $viewModel.confirmPassword, isVisible: $viewModel.isConfirmPasswordVisible, field: .confirmation)
                    
                    if let errorMessage = viewModel.errorMessage {
                        AuthValidationMessage(message: errorMessage)
                    }
                    
                    HStack( spacing: 4) {
                        Image(systemName: isOn ? "checkmark.square.fill" : "square")
                            .imageScale(.large)
                            .onTapGesture(count: 1) {
                                isOn.toggle()
                            }
                            .foregroundStyle(KoinoColor.primary)

                        Text("I agree to the \(Text("Community Guidelines").foregroundStyle(KoinoColor.primary)) and \(Text("Privacy Policy").foregroundStyle(KoinoColor.primary)).")
                            .font(.system(size: 13))
                            .fontWeight(.regular)
                            .foregroundStyle(KoinoColor.onSurfaceVariant)
                    }
                    
                    Button {
                        focusedField = nil
                        Task {
                            await viewModel.register()
                            verificationUser = viewModel.registeredUser
                        }
                    } label: {
                        if viewModel.isLoading {
                            ProgressView().tint(KoinoColor.onPrimary)
                        } else {
                            Text("Create Account")
                        }
                    }
                    .buttonStyle(KoinoPrimaryButtonStyle())
                    .disabled(viewModel.isLoading)
                }
                
                HStack {
                    Spacer()
                    Text("Already have an account?")
                        .font(KoinoFont.bodyLarge)
                        .foregroundStyle(KoinoColor.textSecondary)
                    NavigationLink("Log In", destination: LoginView())
                        .font(KoinoFont.titleMedium)
                        .foregroundStyle(KoinoColor.primary)
                    Spacer()
                }
            }
            .padding(.horizontal, KoinoSpacing.screenHorizontal)
            .padding(.vertical, KoinoSpacing.xxl)
        }
        .background(KoinoColor.background.ignoresSafeArea())
        .navigationTitle("Join Koino")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .scrollDismissesKeyboard(.interactively)
        .navigationDestination(item: $verificationUser) { user in
            if let token = viewModel.registrationToken{
                VerifyEmailView(user: user, token: token)
            }
        }
        
        
    }
    
    @ViewBuilder
    private func passwordField(title: String, text: Binding<String>, isVisible: Binding<Bool>, field: Field) -> some View {
        AuthField(title: title) {
            HStack {
                Group {
                    if isVisible.wrappedValue {
                        TextField(title, text: text)
                            .foregroundStyle(KoinoColor.onBackground)
                    } else {
                        SecureField(title, text: text)
                            .foregroundStyle(KoinoColor.onBackground)
                    }
                }
                .textContentType(.newPassword)
                .focused($focusedField, equals: field)
                
                Button {
                    isVisible.wrappedValue.toggle()
                } label: {
                    Image(systemName: isVisible.wrappedValue ? "eye.slash" : "eye")
                        .foregroundStyle(KoinoColor.onSurfaceVariant)
                }
            }
        }
    }
    
    func loadImage() {
        Task {
            do {
                guard let imageData = try await selectedItem?.loadTransferable(type: Data.self) else { return }
                guard let inputImage = UIImage(data: imageData) else { return }
                guard let jpegData = inputImage.jpegData(compressionQuality: 0.8) else { return }
                processedImage = Image(uiImage: inputImage)
                viewModel.avatarData = jpegData
            } catch {
                processedImage = nil
                viewModel.avatarData = nil
            }
        }
    }
}

#Preview {
    RegistrationView()
}

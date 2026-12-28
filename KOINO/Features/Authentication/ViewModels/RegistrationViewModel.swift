import Foundation
import Combine

@MainActor
final class RegistrationViewModel: ObservableObject {
    @Published var fullName = ""
    @Published var email = ""
    @Published var phoneNumber = ""
    @Published var password = ""
    @Published var confirmPassword = ""
    @Published var isPasswordVisible = false
    @Published var isConfirmPasswordVisible = false
    @Published private(set) var isLoading = false
    @Published var errorMessage: String?
    @Published private(set) var registrationToken: String?
    @Published private(set) var registeredUser: AuthenticatedUser?
    @Published var avatarData: Data?

    private let authenticationService: AuthenticatedService
    

    init(authenticationService: AuthenticatedService? = nil) {
        self.authenticationService = authenticationService ?? AuthenticatedService()
    }

    func register() async {
        errorMessage = nil

        guard let avatarData else {
            errorMessage = "Upload an image."
            return
        }

        guard !fullName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            errorMessage = "Enter your full name."
            return
        }
        guard email.isValidEmail else {
            errorMessage = "Enter a valid email address."
            return
        }
        guard !phoneNumber.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            errorMessage = "Enter your phone number."
            return
        }
        guard password.count >= 8 else {
            errorMessage = "Password must be at least 8 characters."
            return
        }
        guard password == confirmPassword else {
            errorMessage = "Passwords do not match."
            return
        }

        isLoading = true
        defer { isLoading = false }

        do {
            let response = try await authenticationService.register(
                avatarData: avatarData,
                fullName: fullName,
                email: email,
                phoneNumber: phoneNumber,
                password: password,
                passwordConfirmation: confirmPassword
            )
            registrationToken = response.token
            registeredUser = response.user
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

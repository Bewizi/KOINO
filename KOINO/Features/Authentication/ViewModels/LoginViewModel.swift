import Foundation
import Combine

@MainActor
final class LoginViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    @Published var isPasswordVisible = false
    @Published private(set) var isLoading = false
    @Published private(set) var signedInUser: AuthenticatedUser?
    @Published var errorMessage: String?
    @Published var isSignedIn = false
    @Published var token: String?

    private let authenticationService: AuthenticatedService

    init(authenticationService: AuthenticatedService? = nil) {
        self.authenticationService = authenticationService ?? AuthenticatedService()
    }

    var isValid: Bool {
        email.isValidEmail && !password.isEmpty
    }

    func signIn() async {
        errorMessage = nil

        guard email.isValidEmail else {
            errorMessage = "Enter a valid email address."
            return
        }

        guard !password.isEmpty else {
            errorMessage = "Enter your password."
            return
        }

        isLoading = true
        defer { isLoading = false }

        do {
            let response = try await authenticationService.login(email: email, password: password)
            signedInUser = response.user
            token = response.token
            isSignedIn = true
            
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

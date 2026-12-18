import Foundation

struct MockAuthenticatedUser: Identifiable, Hashable {
    let fullName: String
    let email: String

    var id: String { email.lowercased() }
}

enum MockAuthenticationError: LocalizedError {
    case invalidCredentials

    var errorDescription: String? {
        "The email or password is not recognised. Try again."
    }
}

struct MockAuthenticationService {
    func login(email: String, password: String) async throws -> MockAuthenticatedUser {
        try await Task.sleep(nanoseconds: 700_000_000)

        guard email.lowercased() == "hannah.kim@gracefellowship.org", password == "password123" else {
            throw MockAuthenticationError.invalidCredentials
        }

        return MockAuthenticatedUser(fullName: "Hannah Kim", email: email)
    }

    func register(fullName: String, email: String, phoneNumber: String, password: String) async throws -> MockAuthenticatedUser {
        try await Task.sleep(nanoseconds: 900_000_000)
        return MockAuthenticatedUser(fullName: fullName, email: email)
    }
}

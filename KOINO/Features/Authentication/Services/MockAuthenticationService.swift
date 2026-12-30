import Foundation

//struct MockAuthenticatedUser: Identifiable, Hashable {
//    let fullName: String
//    let email: String
//
//    var id: String { email.lowercased() }
//}
//
//enum MockAuthenticationError: LocalizedError {
//    case invalidCredentials
//
//    var errorDescription: String? {
//        "The email or password is not recognised. Try again."
//    }
//}

//struct MockAuthenticationService {
//    func login(email: String, password: String) async throws -> MockAuthenticatedUser {
//        try await Task.sleep(nanoseconds: 700_000_000)
//
//        guard email.lowercased() == "hannah.kim@gracefellowship.org", password == "password123" else {
//            throw MockAuthenticationError.invalidCredentials
//        }
//
//        return MockAuthenticatedUser(fullName: "Hannah Kim", email: email)
//    }
//
//    func register(fullName: String, email: String, phoneNumber: String, password: String) async throws -> MockAuthenticatedUser {
//        try await Task.sleep(nanoseconds: 900_000_000)
//        return MockAuthenticatedUser(fullName: fullName, email: email)
//    }
//}


struct AuthenticatedService {
    func login(email: String, password: String) async throws -> LoginResponse{
        let body = LoginRequest(email: email, password: password)
        
        let response: LoginResponse = try await Server.shared.request(path: "/api/login", method: "POST", body: body)
        
        return response
    }
    
    func register(
        avatarData: Data,
        fullName: String,
        email: String,
        phoneNumber: String,
        password: String,
        passwordConfirmation: String
        
        
    ) async throws -> LoginResponse {
        try await Server.shared.multipartRequest(
            path: "/api/register",
            fields: [
                "fullName": fullName,
                "email": email,
                "phoneNumber": phoneNumber,
                "password": password,
                "password_confirmation": passwordConfirmation
            ],
            fileData: avatarData,
            fileFieldName: "avatarUrl",
            fileName: "avatar.jpg",
            mimeType: "image/jpeg"
        )
    }
    
    
    
    func verifyCode( code:String, token: String )async throws-> VerifyEmailResponse {
        let body = VerifyEmailRequest(code: code)
        
        let response: VerifyEmailResponse =
        try await Server.shared.request(path: "/api/email/verify-code", method: "POST", body: body, token: token)
        
        return response
        
    }
    
    func resendVerificationCode(token: String) async throws {
        let _:ResendVerificationResponse =  try await Server.shared.request(
            path: "/api/email/verification-notification",
            method: "POST",
            body: EmptyRequest(),
            token: token
        )
    }
    
    func logOut(token: String) async throws{
        let _: EmptyResponse = try await Server.shared.request(
            path: "/api/logout",
            method: "POST",
            body: EmptyRequest(),
            token: token
        )
    }
}

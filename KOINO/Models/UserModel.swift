//
//  LoginModel.swift
//  KOINO
//
//  Created by Toluwalase on 25/12/2026.
//

import Foundation

struct AuthenticatedUser: Codable, Identifiable, Hashable {
    let id: String
    let avatarUrl: String?   
    let fullName: String
    let email: String
    let phoneNumber: String?
}

struct LoginResponse: Codable{
    let user: AuthenticatedUser
    let token: String
}

struct LoginRequest: Encodable{
    let email: String
    let password: String
}

struct RegisterRequest: Encodable{
//    let avatarPath: String
    let fullName: String
    let email: String
    let phoneNumber: String
    let password: String
    let passwordConfirmation: String
    
    enum CodingKeys: String, CodingKey {
//        case avatarPath
        case fullName
        case email
        case phoneNumber
        case password
        case passwordConfirmation = "password_confirmation"
    }
}

struct VerifyEmailRequest: Encodable {
    let code: String
}

struct VerifyEmailResponse: Decodable {
    let message: String
    let user: AuthenticatedUser
}

struct VerificationSession {
    let user: AuthenticatedUser
    let token: String
}

struct ResendVerificationResponse: Decodable {
    let status: String
}

struct EmptyRequest:Encodable {}

struct EmptyResponse: Decodable {}

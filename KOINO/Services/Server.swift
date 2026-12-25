//
//  Server.swift
//  KOINO
//
//  Created by Toluwalase on 25/12/2026.
//

import Foundation

final class Server{
    static let shared = Server()
    
    private let baseUrl = "https://25b3-105-113-68-182.ngrok-free.app"
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()
    
    private init(){}
    
    func request<Body: Encodable, Response: Decodable>(
        path: String,
        method: String,
        body: Body? = nil,
        token: String? = nil,
    ) async throws -> Response{
        guard let url = URL(string: baseUrl + path) else{
            throw APError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        if let token {
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }
        
        if let body {
            request.httpBody = try encoder.encode(body)
        }
        
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            
            guard let httpResponse = response as? HTTPURLResponse else {
                throw APError.invalidResponse
            }
            
            guard (200...299).contains(httpResponse.statusCode) else {
                let serverError = try? decoder.decode(ServerErrorResponse.self, from: data)
                throw APError.server(message: serverError?.message ?? "The request failed.")
            }
            
            do {
                return try decoder.decode(Response.self, from: data)
            } catch {
                throw APError.invalidData
            }
        } catch let error as APError {
            throw error
        } catch {
            throw APError.unableToComplete
        }
    }
}

struct ServerErrorResponse: Decodable {
    let message: String
}

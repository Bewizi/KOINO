//
//  Server.swift
//  KOINO
//
//  Created by Toluwalase on 25/12/2026.
//

import Foundation

final class Server{
    static let shared = Server()
    
    private let baseUrl = "https://growthkonnect-backend-production-xn11lu.laravel.cloud"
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

    func multipartRequest<Response: Decodable>(
        path: String,
        fields: [String: String],
        fileData: Data,
        fileFieldName: String,
        fileName: String,
        mimeType: String,
        token: String? = nil
    ) async throws -> Response {
        guard let url = URL(string: baseUrl + path) else {
            throw APError.invalidURL
        }

        let boundary = "Boundary-\(UUID().uuidString)"
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue(
            "multipart/form-data; boundary=\(boundary)",
            forHTTPHeaderField: "Content-Type"
        )

        if let token {
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }

        var body = Data()

        for (name, value) in fields {
            body.append("--\(boundary)\r\n".data(using: .utf8)!)
            body.append(
                "Content-Disposition: form-data; name=\"\(name)\"\r\n\r\n"
                    .data(using: .utf8)!
            )
            body.append("\(value)\r\n".data(using: .utf8)!)
        }

        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append(
            "Content-Disposition: form-data; name=\"\(fileFieldName)\"; filename=\"\(fileName)\"\r\n"
                .data(using: .utf8)!
        )
        body.append("Content-Type: \(mimeType)\r\n\r\n".data(using: .utf8)!)
        body.append(fileData)
        body.append("\r\n".data(using: .utf8)!)
        body.append("--\(boundary)--\r\n".data(using: .utf8)!)

        request.httpBody = body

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
    
    func url(for path: String) -> URL? {
        URL(string: baseUrl + path)
    }
}

struct ServerErrorResponse: Decodable {
    let message: String
}

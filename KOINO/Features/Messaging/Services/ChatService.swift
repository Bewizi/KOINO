//
//  ChatService.swift
//  KOINO
//
//  Created by Toluwalase on 17/12/2026.
//

import Foundation

protocol ChatService {
    func fetchMessages(for conversationID: UUID) async throws -> [ChatMessage]
    
    func sendMessage(
        _ text: String,
        to conversationID: UUID
    ) async throws -> ChatMessage
}

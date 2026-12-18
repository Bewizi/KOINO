//
//  MockChatService.swift
//  KOINO
//
//  Created by Toluwalase on 18/12/2026.
//

import Foundation
 
actor MockChatService: ChatService{
    static let shared = MockChatService()
    private var messages: [UUID: [ChatMessage]] = [:]

        private let currentUserID = UUID()

        func fetchMessages(
            for conversationID: UUID
        ) async throws -> [ChatMessage] {
            try await Task.sleep(nanoseconds: 300_000_000)

            if messages[conversationID] == nil {
                messages[conversationID] = [
                    ChatMessage(
                        id: UUID(),
                        conversationID: conversationID,
                        senderID: UUID(),
                        text: "Hey! How are you holding up this week?",
                        sentAt: Date().addingTimeInterval(-900),
                        isCurrentUser: false
                    )
                ]
            }

            return messages[conversationID, default: []]
        }

        func sendMessage(
            _ text: String,
            to conversationID: UUID
        ) async throws -> ChatMessage {
            try await Task.sleep(nanoseconds: 300_000_000)

            let message = ChatMessage(
                id: UUID(),
                conversationID: conversationID,
                senderID: currentUserID,
                text: text,
                sentAt: Date(),
                isCurrentUser: true
            )

            messages[conversationID, default: []].append(message)

            return message
        }
}


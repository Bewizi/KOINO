//
//  ChatMessage.swift
//  KOINO
//
//  Created by Toluwalase on 16/12/2026.
//

import Foundation

struct ChatMessage: Identifiable, Codable, Equatable {
    let id: UUID
    let conversationID: UUID
    let senderID: UUID
    let text: String
    let sentAt: Date
    let isCurrentUser: Bool

    var time: String {
        sentAt.formatted(date: .omitted, time: .shortened)
    }
}

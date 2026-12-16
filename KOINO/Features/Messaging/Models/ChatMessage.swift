//
//  ChatMessage.swift
//  KOINO
//
//  Created by Toluwalase on 16/12/2026.
//

import Foundation

struct ChatMessage: Identifiable {
    let id = UUID()
    let text: String
    let time: String
    let isCurrentUser: Bool
}

let chatMessages = [
    ChatMessage(
        text: "Hey Hannah! How are you holding up this week?",
        time: "9:41 AM",
        isCurrentUser: false
    ),
    ChatMessage(
        text: "Doing much better now that my studio project is turned in! Really looking forward to Friday night.",
        time: "9:44 AM",
        isCurrentUser: true
    )
]

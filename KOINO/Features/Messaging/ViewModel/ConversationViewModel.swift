//
//  ConversationViewModel.swift
//  KOINO
//
//  Created by Toluwalase on 18/12/2026.
//

import Foundation
import Combine

@MainActor
final class ConversationViewModel: ObservableObject{
    @Published private(set) var messages: [ChatMessage] = []
    @Published var draft = ""
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let conversationID: UUID
    private let chatService: any ChatService
    
    init(
        conversationID: UUID,
        chatService: any ChatService
    ){
        self.conversationID = conversationID
        self.chatService = chatService
    }
    
    func loadMessages() async{
        isLoading = true
        errorMessage = nil
        
        do{
            messages = try await chatService.fetchMessages(for: conversationID)
        }catch{
            errorMessage = "Could  not load messages"
        }
        
        isLoading = false
    }
    
    func sendMessage() async{
        let trimmedText = draft.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !trimmedText.isEmpty else{return}
        
        do{
            let newMessage = try await chatService.sendMessage(trimmedText, to: conversationID)
            
            messages.append(newMessage)
            draft = ""
        }
        catch{
            errorMessage = "Could not send message."
        }
    }
}

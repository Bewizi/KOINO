//
//  ConversationView.swift
//  KOINO
//
//  Created by Toluwalase on 16/12/2026.
//

import SwiftUI

struct ConversationView: View {
    @State private var messageText = ""
    @State private var conversationMessages = chatMessages
    @State private var showingReportBlock = false
    let contactName: String
    var body: some View {
        VStack{
            ConversationHeader(contactName: contactName) {
                showingReportBlock = true
            }
                .frame(maxWidth: .infinity)
                .koinoCard()
            
            ScrollView(showsIndicators: false){
                Text("Today")
                    .font(KoinoFont.labelMedium)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(KoinoColor.surfaceContainerLow)
                    .clipShape(Capsule())
                
                ForEach(chatMessages){
                    message in
                    MessageBubble(message: message)
                }
            }
        }
        .safeAreaInset(edge: .bottom) {
            MessageComposer(text: $messageText) {
                    sendMessage()
                }
        }
        .padding(.horizontal, KoinoSpacing.screenHorizontal)
        .padding(.vertical, KoinoSpacing.xxl)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .navigationBarBackButtonHidden(true)
        .background(KoinoColor.background.ignoresSafeArea())
        .navigationDestination(isPresented: $showingReportBlock) {
            ReportBlockView(memberName: contactName)
        }
    }
    
    private func sendMessage() {
        let trimmedText = messageText.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !trimmedText.isEmpty else { return }

        conversationMessages.append(
            ChatMessage(
                text: trimmedText,
                time: "Now",
                isCurrentUser: true
            )
        )

        messageText = ""
    }
}

#Preview {
    ConversationView(contactName: "Maya Lin")
}

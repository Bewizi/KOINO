//
//  ConversationView.swift
//  KOINO
//
//  Created by Toluwalase on 16/12/2026.
//

import SwiftUI

struct ConversationView: View {
    @StateObject private var viewModel: ConversationViewModel
    @State private var showingReportBlock = false
    let contactName: String

    init(
        contactName: String,
        conversationID: UUID = UUID(),
        chatService: any ChatService = MockChatService.shared
    ) {
        self.contactName = contactName
        _viewModel = StateObject(wrappedValue: ConversationViewModel(
            conversationID: conversationID,
            chatService: chatService
        ))
    }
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
                
                ForEach(viewModel.messages){
                    message in
                    MessageBubble(message: message)
                }
            }
        }
        .safeAreaInset(edge: .bottom) {
            MessageComposer(text: $viewModel.draft) {
                Task {
                    await viewModel.sendMessage()
                }
            }
            .task {
                await viewModel.loadMessages()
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
    
}

#Preview {
    ConversationView(contactName: "Maya Lin")
}

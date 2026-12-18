//
//  MessagesView.swift
//  KOINO
//
//  Created by Toluwalase on 09/12/2026.
//

import SwiftUI

struct MessagesView: View {
    @State private var searchText = ""
    var body: some View {
        VStack(alignment: .leading){
            header
            searchField
                .padding(.bottom, KoinoSpacing.lg)
            ScrollView(showsIndicators: false) {
                    ForEach(messages) { message in
                        NavigationLink{
                            ConversationView(
                                contactName: message.name,
                                conversationID: message.id,
                                chatService: MockChatService.shared
                            )
                        }label: {
                            MessageCard(message: message)
                        }
                        
                    }
            }
        }
        .padding(.horizontal, KoinoSpacing.screenHorizontal)
        .padding(.vertical, KoinoSpacing.xxl)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .navigationBarBackButtonHidden(true)
        .background(KoinoColor.background.ignoresSafeArea())
    }
    
    private var header: some View {
        HStack {
            Text("Members")
                .font(KoinoFont.displayLarge)
                .foregroundStyle(KoinoColor.onBackground)

            Spacer()

            ZStack{
                Circle()
                    .fill(KoinoColor.onPrimary)
                    .stroke(KoinoColor.outlineVariant, lineWidth: 1)
                    .frame(width: 50)
                    .foregroundStyle(KoinoColor.onPrimary)
                
                Image(systemName: "square.and.pencil")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 24)
                    .foregroundStyle(KoinoColor.onBackground)
            }
        }
    }
    
    private var searchField: some View {
        HStack(spacing: KoinoSpacing.lg) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 24))
                .foregroundStyle(KoinoColor.onSurfaceVariant)

            TextField("Search members by name...", text: $searchText)
                .font(KoinoFont.bodyLarge)
        }
        .padding(.horizontal, KoinoSpacing.xxl)
        .frame(height: 58)
        .background(KoinoColor.surface)
        .clipShape(Capsule())
        .overlay {
            Capsule()
                .stroke(KoinoColor.outlineVariant, lineWidth: 1)
        }
    }
}

#Preview {
    MessagesView()
}

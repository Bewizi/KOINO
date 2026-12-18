//
//  MessageBubble.swift
//  KOINO
//
//  Created by Toluwalase on 16/12/2026.
//

import SwiftUI

struct MessageBubble: View {
    let message: ChatMessage
    var body: some View {
        HStack(alignment: .bottom) {
            if !message.isCurrentUser {
                Image("profile")
                    .resizable()
                    .frame(width: 28, height: 28)
                    .clipShape(Circle())
            }

            VStack(alignment: message.isCurrentUser ? .trailing : .leading) {
                VStack(alignment: .leading){
                    Text(message.text)
                        .padding()
                        .foregroundStyle(
                            message.isCurrentUser
                            ? KoinoColor.onPrimary
                            : KoinoColor.onSurface
                        )
                        .clipShape(
                            RoundedRectangle(cornerRadius: 18)
                        )
                }
                .koinoCard(backgroundColor: message.isCurrentUser  ? KoinoColor.primary
                           : KoinoColor.surface)
                .padding(.bottom, KoinoSpacing.xs)
                    
                
                Text("\(message.time)\(message.isCurrentUser ? " · Read" : "")")
                    .font(KoinoFont.labelSmall)
                    .foregroundStyle(KoinoColor.onSurfaceVariant)
            }
            

            if message.isCurrentUser {
                Spacer(minLength: 40)
            }
        }
    }
}

#Preview {
    MessageBubble(message: ChatMessage(id: UUID(), conversationID: UUID(), senderID:  UUID(), text: "Hey Hannah! How are you holding up this week?", sentAt: Date(), isCurrentUser: false))
}

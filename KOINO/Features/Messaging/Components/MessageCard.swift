//
//  MessageCard.swift
//  KOINO
//
//  Created by Toluwalase on 11/12/2026.
//

import SwiftUI

struct Message: Identifiable{
    let id = UUID()
    let name: String
    let message: String
    let timeStamp: String
    var isRead: Bool
}

let messages = [
    Message(name: "Maya Lin", message: "See you Friday! Saving you a seat.", timeStamp: "2m ago", isRead: false),
    Message(name: "Daniel Okafor", message: "Are you joining the trail walk?", timeStamp: "18m ago", isRead: false),
    Message(name: "Sofia Reyes", message: "Thank you so much for checking in on my family!", timeStamp: "2h", isRead: true),
    Message(name: "Caleb Brooks", message: "You: Praying for your last two exams this week!", timeStamp: "Yesterday", isRead: true),
    Message(name: "Chloe Bennett", message: "Just signed up for the Winter Retreat cabin group.", timeStamp: "Mon", isRead: true),
    
]



struct MessageCard: View {
    let message: Message
    var body: some View {
        VStack(alignment: .leading, spacing: KoinoSpacing.xxl) {
            
            HStack(alignment: .top, spacing: KoinoSpacing.md){
                Image("profile")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 40)
                    .clipShape(Circle())
                
                VStack(alignment: .leading, spacing: KoinoSpacing.xs) {
                    HStack{
                        Text(message.name)
                            .font(KoinoFont.headlineMedium)
                            .foregroundStyle(KoinoColor.onSurface)
                        Spacer()
                        Text(message.timeStamp)
                            .font(KoinoFont.labelSmall)
                            .foregroundStyle(message.isRead ? KoinoColor.onSurfaceVariant : KoinoColor.primary)
                    }
                    Text(message.message)
                        .font(KoinoFont.bodyMedium)
                        .foregroundStyle(KoinoColor.onBackground)
                        .multilineTextAlignment(.leading)

                    
                }
            }
           

    
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .koinoCard()
    }
}

#Preview {
    MessageCard(
        message: Message(name: "Maya Lin", message: "See you Friday! Saving you a seat.", timeStamp: "2m ago", isRead: false),
    )
}

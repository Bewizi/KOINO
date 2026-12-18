//
//  MemberCard.swift
//  KOINO
//
//  Created by Toluwalase on 11/12/2026.
//

import SwiftUI

struct MemberCard: View {
    let member:Member
    var body: some View {
        VStack(alignment: .leading, spacing: KoinoSpacing.xxl) {
            
            HStack(alignment: .top, spacing: KoinoSpacing.md){
                Image("profile")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 40)
                    .clipShape(Circle())
                
                VStack(alignment: .leading, spacing: KoinoSpacing.sm) {
                    Text(member.name)
                        .font(KoinoFont.headlineMedium)
                        .foregroundStyle(KoinoColor.onSurface)
                    
                    Text("\(member.role) · \(member.joinedDate)")
                        .font(KoinoFont.bodyLarge)
                        .foregroundStyle(KoinoColor.onSurfaceVariant)
                }
            }
            
            
            HStack(spacing: KoinoSpacing.md) {
                NavigationLink {
                    MemberDetailView(member: member)
                } label: {
                    Text("View Profile")
                        .font(KoinoFont.labelMedium)
                }
                .buttonStyle(
                    KoinoPrimaryButtonStyle(
                        backgroundColor: KoinoColor.secondary,
                        foregroundStyle: KoinoColor.onSecondary
                    )
                )
                
                NavigationLink {
                    ConversationView(contactName: member.name)
                }label:{
                    Text("Start Conversation")
                        .font(KoinoFont.labelMedium)
                }
                .buttonStyle(KoinoPrimaryButtonStyle())
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .koinoCard()
    }
}

#Preview {
    MemberCard(
        member:
            Member(
                name: "Maya Lin",
                role: "Small group host",
                joinedDate: "Mar 2023",
                about: "Small group host & industrial design student.Always down for iced matcha, acoustic worship nights, and Saturday morning trail walks with the crew.",
                involvements: ["Tuesday Small Group", "Hospitality Team", "Trail Walks"],
                imageName: "",
                isOnline: true
            ),
    )
}

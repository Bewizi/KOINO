//
//  MemberCard.swift
//  KOINO
//
//  Created by Toluwalase on 11/12/2026.
//

import SwiftUI


struct Member: Identifiable {
    let id = UUID()
    let name: String
    let role: String
    let joinedDate: String
}

let members = [
    Member(name: "Maya Lin", role: "Small group host", joinedDate: "Mar 2023"),
    Member(name: "Daniel Okafor", role: "Worship team", joinedDate: "Jan 2022"),
    Member(name: "Sofia Reyes", role: "Hospitality crew", joinedDate: "Sep 2023"),
    Member(name: "Caleb Brooks", role: "College ministry", joinedDate: "Nov 2024"),
    Member(name: "Noah Patel", role: "Media & Sound", joinedDate: "May 2024"),
]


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
                Button("View Profile") {
                    // Add profile navigation later
                }
                .buttonStyle(
                    KoinoPrimaryButtonStyle(
                        backgroundColor: KoinoColor.secondary,
                        foregroundStyle: KoinoColor.onSecondary
                    )
                )
                .foregroundStyle(KoinoColor.onSecondary)

                Button("Start Conversation") {
                    // Add messaging navigation later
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
                joinedDate: "Mar 2023"
            ),
    )
}

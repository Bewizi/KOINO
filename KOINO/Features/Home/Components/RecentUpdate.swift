//
//  RecentUpdate.swift
//  KOINO
//
//  Created by Toluwalase on 10/12/2026.
//

import SwiftUI

struct Recent: Identifiable{
    let id = UUID()
    let name:String
    let message:String
    let time:String
}

let recentUpdate = [
    Recent(
        name: "Maya Lin",
        message: "Hosting Tuesday small group at my apartment this week—bringing homemade cinnamon rolls!",
        time: "3h ago"
    ),
    
    Recent(
        name: "Sofia Reyes",
        message: "Thank you all for praying for my sister's surgery. Everything went smoothly and she's recovering well.",
        time: "Yesterday"
    ),Recent(
        name: "Sofia Reyes",
        message: "Thank you all for praying for my sister's surgery. Everything went smoothly and she's recovering well.",
        time: "Yesterday"
    ),Recent(
        name: "Sofia Reyes",
        message: "Thank you all for praying for my sister's surgery. Everything went smoothly and she's recovering well.",
        time: "Yesterday"
    ),Recent(
        name: "Sofia Reyes",
        message: "Thank you all for praying for my sister's surgery. Everything went smoothly and she's recovering well.",
        time: "Yesterday"
    ),Recent(
        name: "Sofia Reyes",
        message: "Thank you all for praying for my sister's surgery. Everything went smoothly and she's recovering well.",
        time: "Yesterday"
    ),Recent(
        name: "Sofia Reyes",
        message: "Thank you all for praying for my sister's surgery. Everything went smoothly and she's recovering well.",
        time: "Yesterday"
    ),Recent(
        name: "Sofia Reyes",
        message: "Thank you all for praying for my sister's surgery. Everything went smoothly and she's recovering well.",
        time: "Yesterday"
    ),
    Recent(
        name: "Sofia Reyes",
        message: "Thank you all for praying for my sister's surgery. Everything went smoothly and she's recovering well.",
        time: "Yesterday"
    )
]

struct RecentUpdateRow: View {
    let updates:[Recent]
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: KoinoSpacing.md) {
                       ForEach(updates) { update in
                           RecentUpdate(update: update)

                           if update.id != updates.last?.id {
                               Divider()
                           }
                       }
                   }
               }
               .frame(height: 300)
               .koinoCard()
    }
}

#Preview {
    RecentUpdateRow(
        updates: recentUpdate
    )
}

struct RecentUpdate: View {
    let update:Recent
    var body: some View {
        HStack(alignment: .top){
            Image("profile")
                .resizable()
                .scaledToFit()
                .frame(width: 40)
                .clipShape(Circle())
            
            VStack(alignment: .leading,spacing: KoinoSpacing.xs){
                Text(update.name)
                    .font(KoinoFont.titleMedium)
                    .foregroundStyle(KoinoColor.onSurface)
                Text(update.message)
                    .font(KoinoFont.bodyMedium)
                    .foregroundStyle(KoinoColor.onSurfaceVariant)
                    .lineHeight(.leading(increase: 8))
            }
            Text(update.time)
                .font(KoinoFont.labelMedium)
                .foregroundStyle(KoinoColor.onSurfaceVariant)
        }
    }
}

#Preview {
    RecentUpdate(update: Recent(
        name: "Sofia Reyes",
        message: "Thank you all for praying for my sister's surgery. Everything went smoothly and she's recovering well.",
        time: "Yesterday"
    ))
}

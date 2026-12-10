//
//  ActivityCard.swift
//  KOINO
//
//  Created by Toluwalase on 10/12/2026.
//

import SwiftUI

struct Activity: Identifiable{
    let id = UUID()
    let month: String
    let date: String
    let title:String
    let event: String
}

let activity = [
    Activity(
        month: "DEC",
        date: "11",
        title: "Friday Night Worship",
        event: "7:00 PM · Fellowship Hall"
    ),
    
    Activity(
        month: "DEC",
        date: "12",
        title: "Saturday Trail Walk",
        event: "9:30 AM · Cedar Ridge Park"
    )
]

struct ActivityView: View {
    let activities:[Activity]
    var body: some View {
        ScrollView(showsIndicators: false) {
            LazyVStack(spacing: KoinoSpacing.md) {
                ForEach(activities) { activity in
                    ActivityCard(activity: activity)
                }
            }
        }
    }
}

#Preview {
    ActivityView(activities: activity )
}

struct ActivityCard: View {
    let activity:Activity
    var body: some View {
        HStack(spacing: KoinoSpacing.lg){
            VStack{
                Text(activity.month)
                    .font(KoinoFont.labelSmall)
                Text(activity.date)
                    .font(KoinoFont.titleLarge)
            }
            .padding(.vertical, 10)
            .padding(.horizontal, 12)
            .foregroundStyle(KoinoColor.onSecondary)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(KoinoColor.secondary)
            )
            
            
            VStack(alignment: .leading, spacing: KoinoSpacing.xs){
                Text(activity.title)
                    .font(KoinoFont.titleMedium)
                    .foregroundStyle(KoinoColor.onSurface)
                Text(activity.event)
                    .font(KoinoFont.bodyMedium)
                    .foregroundStyle(KoinoColor.onSurfaceVariant)
            }
            
            Spacer()
            
            Image(systemName: "chevron.forward")
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .koinoCard()
    }
}

#Preview {
    ActivityCard(activity: Activity(
        month: "DEC",
        date: "11",
        title: "Friday Night Worship",
        event: "7:00 PM · Fellowship Hall"
    ),)
}

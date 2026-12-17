//
//  NotificationCardView.swift
//  KOINO
//
//  Created by Toluwalase on 17/12/2026.
//

import SwiftUI

struct NotificationCardView: View {
    let notification: NotificationItem
    var body: some View {
        HStack(spacing: KoinoSpacing.md){
            ZStack(alignment: .bottomTrailing){
                if notification.iconName == NotificationType.message{
                    Image("profile")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 44)
                        .clipShape(Circle())
                    
                    ZStack{
                        Circle()
                            .foregroundStyle(KoinoColor.primary)
                            .frame(width: 20)
                        
                        Image(systemName: "message")
                            .resizable()
                            .scaledToFit()
                            .foregroundStyle(KoinoColor.onPrimary)
                            .frame(width: 12)
                    }
                }
            }
            
            if notification.iconName == NotificationType.announcement{
                ZStack{
                    Circle()
                        .foregroundStyle(KoinoColor.secondary)
                        .frame(width: 44)
                    
                    Image(systemName: "megaphone")
                        .resizable()
                        .scaledToFit()
                        .foregroundStyle(KoinoColor.onSecondary)
                        .frame(width: 22)
                }
            }
            
            
            if notification.iconName == NotificationType.reminder{
                ZStack{
                    Circle()
                        .foregroundStyle(KoinoColor.surfaceContainerLow)
                        .frame(width: 44)
                    
                    Image(systemName: "calendar.day")
                        .resizable()
                        .scaledToFit()
                        .foregroundStyle(KoinoColor.onBackground)
                        .frame(width: 22)
                }
            }
            
            
            if notification.iconName == NotificationType.postUpdate{
                Image("profile")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 44)
                    .clipShape(Circle())
            }
            HStack(alignment:.top){
                VStack(alignment:.leading, spacing: KoinoSpacing.xs){
                    Text(notification.title)
                        .font(KoinoFont.titleMedium)
                        .foregroundStyle(KoinoColor.onBackground)
                    Text("\(notification.message)")
                        .font(KoinoFont.bodyMedium)
                        .foregroundStyle(KoinoColor.onSurfaceVariant)
                    Text(notification.timestamp)
                        .font(KoinoFont.labelSmall)
                        .foregroundStyle(KoinoColor.onSurfaceVariant)
                }
                Spacer()
                Circle()
                    .frame(width: 10)
                    .foregroundStyle(notification.isRead ? Color.clear  : KoinoColor.primary)
            }
        }
        .padding(.vertical, KoinoSpacing.lg)
        .koinoCard()
    }
}

#Preview {
    NotificationCardView(notification: NotificationItem(
        type: .message,
        iconName: .message,
        title: "New message from Maya Lin",
        message: "See you Friday! Saving you a seat.",
        timestamp: "2m ago",
        isRead: false),
    )
}

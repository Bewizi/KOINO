//
//  NotificationItem.swift
//  KOINO
//
//  Created by Toluwalase on 17/12/2026.
//

import Foundation

struct NotificationItem: Identifiable{
    let id = UUID()
    let type: NotificationType
    let iconName: NotificationType
    let title: String
    let message: String
    let timestamp: String
    var isRead: Bool
}

let notification = [
    NotificationItem(
        type: .message,
        iconName: .message,
        title: "New message from Maya Lin",
        message: "See you Friday! Saving you a seat.",
        timestamp: "2m ago",
        isRead: false
    ),
    
    NotificationItem(
        type: .message,
        iconName: .message,
        title: "New message from Daniel",
        message: "Are you joining the trail walk?",
        timestamp: "18m ago",
        isRead: false
    ),
    
    NotificationItem(
        type: .announcement,
        iconName: .announcement,
        title: "Community Announcement",
        message: "Winter Retreat sign-ups are now open for Jan 16–18.",
        timestamp: "2h ago",
        isRead: false
    ),
    
    NotificationItem(
        type: .reminder,
        iconName: .reminder,
        title: "Activity Reminder",
        message: "Friday Night Worship starts tomorrow at 7:00 PM in Fellowship Hall.",
        timestamp: "Yesterday",
        isRead: true
    ),
    
    NotificationItem(
        type: .postUpdate,
        iconName: .postUpdate,
        title: "Sofia Reyes posted an update",
        message: "Shared a thank-you note with the fellowship.",
        timestamp: "2d ago",
        isRead: true
    ),
]

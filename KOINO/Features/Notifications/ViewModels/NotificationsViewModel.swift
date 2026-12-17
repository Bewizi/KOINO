//
//  NotificationsViewModel.swift
//  KOINO
//
//  Created by Toluwalase on 17/12/2026.
//

import Foundation
import Combine

@MainActor
final class NotificationsViewModel: ObservableObject {
    @Published private(set) var notifications: [NotificationItem] = []

    init() {
        notifications = [
            NotificationItem(
                type: .message,
                iconName: NotificationType.message,
                title: "New message from Maya Lin",
                message: "See you Friday! Saving you a seat.",
                timestamp: "2m ago",
                isRead: false
            ),
            NotificationItem(
                type: .announcement,
                iconName: NotificationType.announcement,
                title: "Community Announcement",
                message: "Winter Retreat sign-ups are now open.",
                timestamp: "2h ago",
                isRead: false
            )
        ]
    }

    func markAllAsRead() {
        notifications = notifications.map { notification in
            var updatedNotification = notification
            updatedNotification.isRead = true
            return updatedNotification
        }
    }

    func markAsRead(_ notification: NotificationItem) {
        guard let index = notifications.firstIndex(where: {
            $0.id == notification.id
        }) else {
            return
        }

        notifications[index].isRead = true
    }
}

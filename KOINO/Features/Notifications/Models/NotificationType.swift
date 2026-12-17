//
//  NotificationType.swift
//  KOINO
//
//  Created by Toluwalase on 17/12/2026.
//

import Foundation

enum NotificationType{
    case message
    case announcement
    case reminder
    case postUpdate
    
    var iconName: String {
        switch self {
        case .message:
            return "message"
        case .announcement:
            return "megaphone"
        case .reminder:
            return "calendar"
        case .postUpdate:
            return "person"
        }
    }
}



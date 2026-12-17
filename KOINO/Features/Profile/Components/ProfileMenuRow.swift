//
//  ProfileMenuRow.swift
//  KOINO
//
//  Created by Toluwalase on 15/12/2026.
//

import SwiftUI

struct ProfileMenuItem: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let color: Color
}

let accountItems = [
    ProfileMenuItem(
        title: "Edit Profile",
        icon: "pencil",
        color: KoinoColor.primary
    ),
    ProfileMenuItem(
        title: "Notifications",
        icon: "bell",
        color: KoinoColor.primary
    ),
    ProfileMenuItem(
        title: "Privacy & Security",
        icon: "shield",
        color: KoinoColor.primary
    ),
    ProfileMenuItem(
        title: "App Settings",
        icon: "slider.horizontal.3",
        color: KoinoColor.primary
    ),
    ProfileMenuItem(
        title: "Help & Support",
        icon: "questionmark.circle",
        color: KoinoColor.primary
    ),
    ProfileMenuItem(
        title: "Log Out",
        icon: "rectangle.portrait.and.arrow.right",
        color: KoinoColor.error
    )
]


let memberActions = [
    ProfileMenuItem(
        title: "Report Member",
        icon: "flag",
        color: KoinoColor.onSurfaceVariant
    ),
    ProfileMenuItem(
        title: "Block Member",
        icon: "nosign",
        color: KoinoColor.error
    )
]
struct ProfileMenuRow: View {
    let item: ProfileMenuItem
    var body: some View {
            HStack(spacing: KoinoSpacing.lg) {
                        Image(systemName: item.icon)
                            .font(.system(size: 22))
                            .foregroundStyle(item.color)
                            .frame(width: 28)

                        Text(item.title)
                            .font(KoinoFont.titleLarge)
                            .foregroundStyle(item.color == KoinoColor.error
                                ? KoinoColor.error
                                : KoinoColor.onSurface)

                        Spacer()

                        Image(systemName: "chevron.right")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundStyle(item.color == KoinoColor.error
                                ? KoinoColor.error
                                : KoinoColor.onSurfaceVariant)
                    }
                    .padding(.horizontal, KoinoSpacing.xxl)
                    .frame(height: 72)
        }
      
}

#Preview {
    ProfileMenuRow(item:  ProfileMenuItem(
        title: "Log Out",
        icon: "rectangle.portrait.and.arrow.right",
        color: KoinoColor.error
    ))
}

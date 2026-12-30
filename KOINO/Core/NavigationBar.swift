//
//  NavigationBar.swift
//  KOINO
//
//  Created by Toluwalase on 09/12/2026.
//

import SwiftUI

struct NavigationBar: View {
    let user: AuthenticatedUser
    let token: String
    let onLogout: () -> Void
    @State private var selectedTab = 0

    init(
        user: AuthenticatedUser,
        token: String,
        onLogout: @escaping () -> Void = {}
    ) {
        self.user = user
        self.token = token
        self.onLogout = onLogout
    }
    var body: some View {
        VStack(spacing: 0) {
            
            // Only the screen content belongs inside NavigationStack
            NavigationStack {
                Group {
                    switch selectedTab {
                    case 0:
                        HomeView(user:user)
                    case 1:
                        MembersView()
                    case 2:
                        MessagesView()
                    case 3:
                        ProfileView(user: user, token: token, onLogout: onLogout)
                    default:
                        HomeView(user:user)
                    }
                }
            }
            
            // The tab bar belongs outside NavigationStack
            HStack(alignment: .bottom) {
                tabButton(
                    title: "Home",
                    icon: selectedTab == 0 ? "house.fill" : "house",
                    index: 0
                )
                
                tabButton(
                    title: "Members",
                    icon: selectedTab == 1 ? "person.2.fill" : "person.2",
                    index: 1
                )
                
                tabButton(
                    title: "Messages",
                    icon: selectedTab == 2 ? "message.fill" : "message",
                    index: 2
                )
                
                tabButton(
                    title: "Profile",
                    icon: selectedTab == 3 ? "person.fill" : "person",
                    index: 3
                )
            }
            .padding(.top, 8)
            .padding(.bottom, 8)
            .padding(.horizontal, 20)
            .frame(height: 91)
            .background(Color.white)
        }
        
        
    }
    
    @ViewBuilder
    private func tabButton(
        title: String,
        icon: String,
        index: Int
    ) -> some View {
        
        Button {
            selectedTab = index
        } label: {
            
            VStack(spacing: 4) {
                
                
                Image(systemName: icon)
                    .renderingMode(.template)
                    .font(.system(size: 24))
                    .foregroundStyle(selectedTab == index ? KoinoColor.primary : KoinoColor.onSurfaceVariant)
                
                
                Text(
                    title,
                )
                .font(KoinoFont.labelSmall)
                .foregroundStyle(selectedTab == index ? KoinoColor.primary : KoinoColor.onSurfaceVariant)
            }
            
            .frame(maxWidth: .infinity)
        }
        
        
    }
}

#Preview {
    NavigationBar(user: AuthenticatedUser(
        id: "preview-id",
        avatarUrl: nil,
        fullName: "Hannah Kim",
        email: "hannah@example.com",
        phoneNumber: nil
    ), token: "preview-token", onLogout: {})
}

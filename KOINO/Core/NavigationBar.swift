//
//  NavigationBar.swift
//  KOINO
//
//  Created by Toluwalase on 09/12/2026.
//

import SwiftUI

struct NavigationBar: View {
    @State private var selectedTab = 0
    var body: some View {
        NavigationStack{
            VStack(spacing: 0) {
                
                // Content
                Group {
                    switch selectedTab {
                    case 0:
                        HomeView()
                        
                    case 1:
                        MembersView()
                        
                    case 2:
                        MessagesView()
                        
                    case 3:
                        ProfileView()
                        
                    default:
                        HomeView()
                    }
                }
                
                // Custom Tab Bar
                HStack(alignment: .bottom) {
                    tabButton(title: "Home", icon: selectedTab == 0 ? "house.fill" : "house", index: 0)
                    
                    tabButton(title: "Members", icon: selectedTab == 1 ? "person.2.fill" : "person.2", index: 1)
                    
                    tabButton(title: "Messages", icon:selectedTab == 2 ? "message.fill" : "message", index: 2)

                    tabButton(title: "Profile", icon: selectedTab == 3 ? "person.fill" : "person", index: 3)
                    
                }
                .padding(.top, 8)
                .padding(.bottom, 8)
                .padding(.horizontal, 20)
                .frame(height: 91)
                    .background(
                        UnevenRoundedRectangle(
                                topLeadingRadius: 32,
                                bottomLeadingRadius: 32,
                                bottomTrailingRadius: 32,
                                topTrailingRadius: 32
                            )
                            .fill(Color.white)
                    )
            }
            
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
    NavigationBar()
}

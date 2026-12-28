//
//  HomeView.swift
//  KOINO
//
//  Created by Toluwalase on 08/12/2026.
//

import SwiftUI

struct HomeView: View {
    var user: AuthenticatedUser
    
    private var firstName: String {
        user.fullName
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .split(separator: " ")
            .first
            .map(String.init) ?? "there"
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: KoinoSpacing.xxl){
            HStack{
                VStack(alignment: .leading, spacing: KoinoSpacing.xs){
                    Text("Hey, \(firstName)")
                        .font(KoinoFont.headlineLarge)
                        .foregroundStyle(KoinoColor.onSurface)
                    Text("Welcome back to Grace Youth")
                        .font(KoinoFont.bodyMedium)
                        .foregroundStyle(KoinoColor.onSurfaceVariant)
                }
                Spacer()
                HStack{
                    NavigationLink{
                        NotificationView()
                    }label: {
                        ZStack{
                            Circle()
                                .fill(KoinoColor.onPrimary)
                                .stroke(KoinoColor.outlineVariant, lineWidth: 1)
                                .frame(width: 50)
                                .foregroundStyle(KoinoColor.onPrimary)
                            
                            Image(systemName: "bell.badge")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 24)
                                .foregroundStyle(KoinoColor.onBackground)
                                
                        }
                    }
                   
                    Image("profile")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 40)
                        .clipShape(Circle())
                    
                }
            }
            ScrollView(showsIndicators: false){
                VStack(spacing: KoinoSpacing.xxl){
                    //            Prominent Check-In Encouragement Card
                    VStack(alignment: .leading, spacing: KoinoSpacing.md){
                        HStack{
                            HStack{
                                
                                Image(systemName: "heart")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 14)
                                
                                
                                Text("Check in on someone")
                                    .font(KoinoFont.labelSmall)
                            }
                            .foregroundStyle(KoinoColor.onSecondary)
                            .padding(.horizontal, KoinoSpacing.md)
                            .padding(.vertical, KoinoSpacing.sm)
                            .background(KoinoColor.onPrimary)
                            .clipShape(Capsule())
                            
                            Spacer()
                            
                            Text("Weekly care")
                                .font(KoinoFont.labelSmall)
                                .foregroundStyle(KoinoColor.onSecondary)
                            
                        }
                        HStack(spacing: KoinoSpacing.sm){
                            Image("profile")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 48)
                                .clipShape(Circle())
                            VStack(alignment: .leading, spacing: KoinoSpacing.xs){
                                Text("Send a quick note to Caleb")
                                    .font(KoinoFont.titleLarge)
                                    .foregroundStyle(KoinoColor.onSecondary)
                                Text("He's wrapping up finals week—let him know you're thinking of him.")
                                    .font(KoinoFont.bodyMedium)
                                    .foregroundStyle(KoinoColor.onSecondary)
                                    .lineHeight(.leading(increase: 10))
                            }
                        }
                        
                        HStack{
                            Button {
                                
                            } label: {
                                HStack(spacing: KoinoSpacing.md){
                                    Image(systemName: "message")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 18)
                                    Text("Check on Caleb")
                                        .font(KoinoFont.labelMedium)
                                    
                                }
                            }
                            .buttonStyle(KoinoPrimaryButtonStyle())
                            
                            Button {
                                
                            } label: {
                                Text("Browse")
                                    .font(KoinoFont.labelMedium)
                                    .foregroundStyle(KoinoColor.onSecondary)
                            }
                            .buttonStyle(KoinoPrimaryButtonStyle(backgroundColor: KoinoColor.onPrimary))
                        }
                        
                        
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .koinoCard(backgroundColor: KoinoColor.secondary)
                    
                    
                    //            community Announcement
                    VStack(alignment: .leading, spacing: KoinoSpacing.md){
                        HStack{
                            Text("Community Announcement")
                                .font(KoinoFont.titleLarge)
                                .foregroundStyle(KoinoColor.onBackground)
                            Spacer()
                            Text("Pinned")
                                .font(KoinoFont.labelMedium)
                                .foregroundStyle(KoinoColor.onSurfaceVariant)
                        }
                        
                        VStack(alignment: .leading){
                            HStack{
                                HStack{
                                    Circle()
                                        .frame(width: 6)
                                        .background(KoinoColor.success)
                                        .foregroundStyle(KoinoColor.success)
                                    
                                    Text("New")
                                        .font(KoinoFont.labelSmall)
                                        .foregroundStyle(KoinoColor.depths)
                                }
                                .padding(.horizontal, KoinoSpacing.md)
                                .padding(.vertical, KoinoSpacing.sm)
                                .background(KoinoColor.successContainer)
                                .clipShape(Capsule())
                                
                                Spacer()
                                
                                Text("2h ago")
                                    .font(KoinoFont.labelMedium)
                                    .foregroundStyle(KoinoColor.onSurfaceVariant)
                            }
                            .padding(.bottom, KoinoSpacing.md)
                            
                            
                            VStack(alignment: .leading, spacing: KoinoSpacing.xs){
                                Text("Winter Retreat Sign-Ups Open")
                                    .font(KoinoFont.titleLarge)
                                    .foregroundStyle(KoinoColor.onBackground)
                                Text("We're heading up to Pinecrest Lodge Jan 16–18 for a weekend of rest, worship, and fireside hangs. Early spots close Sunday.")
                                    .font(KoinoFont.bodyMedium)
                                    .foregroundStyle(KoinoColor.onSurfaceVariant)
                                    .lineHeight(.leading(increase: 12))
                            }
                            .padding(.bottom, KoinoSpacing.md)
                            
                            VStack(alignment: .leading){
                                Divider()
                                HStack(spacing: KoinoSpacing.md){
                                    Image("profile")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 48)
                                        .clipShape(Circle())
                                    Text("Posted by Daniel Okafor")
                                        .font(KoinoFont.labelMedium)
                                        .foregroundStyle(KoinoColor.onSurfaceVariant)
                                }
                            }
                            
                            
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .koinoCard()
                    }
                    
                    //            Upcoming Youth Activities
                    VStack(alignment: .leading, spacing: KoinoSpacing.md){
                        HStack{
                            Text("Upcoming Activities")
                                .font(KoinoFont.titleLarge)
                                .foregroundStyle(KoinoColor.onBackground)
                            Spacer()
                            Text("This week")
                                .font(KoinoFont.labelMedium)
                                .foregroundStyle(KoinoColor.primary)
                        }
                        
                        ActivityView(activities: activity)
                    }
                    
//                    Recent Community Updates
                    VStack(alignment: .leading, spacing: KoinoSpacing.md){
                        HStack{
                            Text("Recent Updates")
                                .font(KoinoFont.titleLarge)
                                .foregroundStyle(KoinoColor.onBackground)
                        }
                        
                        RecentUpdateRow(updates: recentUpdate)
                    }
                }
            }
            
        }
        .padding(.horizontal, KoinoSpacing.screenHorizontal)
        .padding(.vertical, KoinoSpacing.xxl)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .navigationBarBackButtonHidden(true)
        .background(KoinoColor.background.ignoresSafeArea())
        
    }
}

#Preview {
    HomeView(user:
                AuthenticatedUser(
                    id: "preview-id",
                    avatarUrl: nil,
                    fullName: "Hannah Kim",
                    email: "hannah@example.com",
                    phoneNumber: nil
                )
    )
}

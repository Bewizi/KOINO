//
//  HomeView.swift
//  KOINO
//
//  Created by Toluwalase on 08/12/2026.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        VStack(alignment: .leading){
            HStack{
                VStack(alignment: .leading, spacing: KoinoSpacing.xs){
                    Text("Hey, Hannah")
                        .font(KoinoFont.headlineLarge)
                        .foregroundStyle(KoinoColor.onSurface)
                    Text("Welcome back to Grace Youth")
                        .font(KoinoFont.bodyMedium)
                        .foregroundStyle(KoinoColor.onSurfaceVariant)
                }
                Spacer()
                HStack{
                    ZStack{
                        Circle()
                            .stroke(KoinoColor.outlineVariant, lineWidth: 1)
                            .frame(width: 50)
                            .foregroundStyle(KoinoColor.onPrimary)
                        
                        Image(systemName: "bell.badge")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 24)
                            
                    }
                    Image("profile")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 40)
                        .clipShape(Circle())
                    
                }
            }
            
            VStack(alignment: .leading, spacing: KoinoSpacing.md){
                HStack(spacing: KoinoSpacing.sm){
                    Image("profile")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 48)
                        .clipShape(Circle())
                    VStack(alignment: .leading){
                     Text("Send a quick note to Caleb")
                            .font(KoinoFont.titleLarge)
                            .foregroundStyle(KoinoColor.onSecondary)
                     Text("He's wrapping up finals week—let him know you're thinking of him.")
                            .font(KoinoFont.bodyMedium)
                            .foregroundStyle(KoinoColor.onSecondary)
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
                    }
                    .buttonStyle(KoinoPrimaryButtonStyle())
                }
              
                
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .koinoCard(backgroundColor: .red)
            
            
//            community Announcement
            VStack{
                HStack{
                    Text("Community Announcement")
                        .font(KoinoFont.titleLarge)
                    Spacer()
                    Text("Pinned")
                        .font(KoinoFont.labelMedium)
                        .foregroundStyle(KoinoColor.onSurfaceVariant)
                }
            }
            
        }
        .padding(.horizontal, KoinoSpacing.screenHorizontal)
        .padding(.vertical, KoinoSpacing.xxl)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(KoinoColor.background.ignoresSafeArea())
        
    }
}

#Preview {
    HomeView()
}

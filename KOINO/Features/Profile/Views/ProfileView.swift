//
//  ProfileView.swift
//  KOINO
//
//  Created by Toluwalase on 09/12/2026.
//

import SwiftUI

struct ProfileView: View {
    let user: AuthenticatedUser
    let token: String
    let onLogout: () -> Void
    @State private var errorMessage: String?
    @State private var isLoggingOut = false
    
    private var imageURL: URL? {
        guard let avatarUrl = user.avatarUrl else {
            return nil
        
        }

//        return URL(string: avatarUrl)
        
       return Server.shared.url(for: "/storage/\(avatarUrl)")
    }
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false){
            VStack(spacing: KoinoSpacing.xl){
                VStack(spacing:KoinoSpacing.lg){
                    
                    AsyncImage(url: imageURL) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                                .frame(width: 112, height: 112)

                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(width: 112, height: 112)
                                .clipShape(Circle())

                        case .failure:
                            Image("profile")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 112, height: 112)
                                .clipShape(Circle())

                        @unknown default:
                            Image("profile")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 112, height: 112)
                                .clipShape(Circle())
                        }
                    }
                    
                   
                    
                    VStack(spacing: KoinoSpacing.xs){
                        Text("\(user.fullName)")
                            .font(KoinoFont.headlineLarge)
                            .foregroundStyle(KoinoColor.onSurface)
                        Text("Member since March 2023")
                            .font(KoinoFont.labelMedium)
                            .foregroundStyle(KoinoColor.onSecondary)
                            .padding(.horizontal, KoinoSpacing.md)
                            .padding(.vertical, KoinoSpacing.xs)
                            .background(
                                RoundedRectangle(cornerRadius: 100)
                                    .fill(KoinoColor.secondary)
                            )
                    }
                    
                    Text("Small group host & industrial design student. Always down for iced matcha, acoustic worship nights, and Saturday morning trail\n walks with the crew.")
                        .font(KoinoFont.bodyMedium)
                        .foregroundStyle(KoinoColor.onSurfaceVariant)
                        .lineHeight(.leading(increase: 8))
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity)
                .koinoCard()
                
                VStack(spacing: 0) {
                    ForEach(accountItems) { item in
                        if item.title == "Privacy & Security"{
                            NavigationLink {
                                PrivacySecurityView()
                            } label: {
                                ProfileMenuRow(item: item)
                            }
                        }else if item.title == "Notifications"{
                            NavigationLink{
                                NotificationView()
                            } label:{
                                ProfileMenuRow(item: item)
                            }
                        }
                        else if item.title == "Log Out" {
                            Button {
                                logOut()
                            } label: {
                                ProfileMenuRow(item: item)
                            }
                            .buttonStyle(.plain)
                            .disabled(isLoggingOut)
                        }
                        else{
                            ProfileMenuRow(item: item)
                        }
                        if item.id != accountItems.last?.id {
                            Divider()
                        }
                    }
                }
                .background(KoinoColor.surface)
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .overlay {
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(KoinoColor.outlineVariant)
                }
            }
            
        }
        .padding(.horizontal, KoinoSpacing.screenHorizontal)
        .padding(.vertical, KoinoSpacing.xxl)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .navigationBarBackButtonHidden(true)
        .background(KoinoColor.background.ignoresSafeArea())
    }

    private func logOut() {
        guard !isLoggingOut else {
            return
        }

        isLoggingOut = true

        Task {
            do {
                try await AuthenticatedService().logOut(token: token)
                await MainActor.run {
                    onLogout()
                }
            } catch {
                await MainActor.run {
                    isLoggingOut = false
                    errorMessage = error.localizedDescription
                }
            }
        }
    }
}

#Preview {
    ProfileView(
        user:
            AuthenticatedUser(
                    id: "preview-id",
                    avatarUrl: nil,
                    fullName: "Hannah Kim",
                    email: "hannah@example.com",
                    phoneNumber: nil
            ),
        token: "",
        onLogout: {}
    )
}

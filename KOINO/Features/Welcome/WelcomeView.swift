//
//  WelcomeView.swift
//  KOINO
//
//  Created by Toluwalase on 08/12/2026.
//

import SwiftUI

struct WelcomeView: View {
    var body: some View {
        NavigationStack{
            VStack(spacing: KoinoSpacing.lg) {
                Image( "logo")
                    .font(.system(size: 42, weight: .semibold))
                    .foregroundStyle(KoinoColor.accent)
                    .koinoCard()
                    .padding(.bottom, 24)
                
                VStack(spacing: KoinoSpacing.md){
                    Text("Stay connected. Stay together.")
                        .koinoTitle()
                        .multilineTextAlignment(.center)
                    
                    Text("A private space for our church youth fellowship to check in on one another, share life, and stay close through the week.")
                        .koinoBody()
                        .foregroundStyle(KoinoColor.textSecondary)
                        .multilineTextAlignment(.center)
                        .lineHeight(.loose)
                }
                .padding(.bottom, 95)
                
                
                VStack(spacing: KoinoSpacing.md){
                    NavigationLink("Get Started", destination: RegistrationView())
                        .buttonStyle(KoinoPrimaryButtonStyle())
                    
                    HStack(alignment: .center){
                        Text(
                            "Already part of our fellowship?"
                        )
                        .koinoBodyMedium()
                        NavigationLink{
                            LoginView()
                        }label:{
                            Text(
                                "Log in"
                            )
                            .koinoTitleMedium()
                        }
                    }
                }
                
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(.horizontal, KoinoSpacing.screenHorizontal)
            .background(KoinoColor.background.ignoresSafeArea())
        }
    }
}

#Preview {
    WelcomeView()
}

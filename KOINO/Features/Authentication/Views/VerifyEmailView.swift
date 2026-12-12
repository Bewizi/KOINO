//
//  VerifyEmailView.swift
//  KOINO
//
//  Created by Toluwalase on 12/12/2026.
//

import SwiftUI

struct VerifyEmailView: View {
    var body: some View {
        VStack{
//            icon
            ZStack{
                Circle()
                    .fill(KoinoColor.secondary)
                    .frame(width: 64)
                Image("email_checkbox")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 32)
            }
            .padding(.bottom, KoinoSpacing.md)
            VStack(spacing: KoinoSpacing.xs){
                Text("Verify your email")
                    .font(KoinoFont.headlineLarge)
                    .foregroundStyle(KoinoColor.onBackground)
                Text("Enter the 6-digit code we sent to \(Text("hannah.kim@gracefellowship.org").foregroundStyle(KoinoColor.onSurfaceVariant))")
                    .font(KoinoFont.bodyMedium)
                    .foregroundStyle(KoinoColor.onBackground)
            }
        }
        .padding(.horizontal, KoinoSpacing.screenHorizontal)
        .padding(.vertical, KoinoSpacing.xxl)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .navigationBarBackButtonHidden(true)
        .background(KoinoColor.background.ignoresSafeArea())
    }
}

#Preview {
    VerifyEmailView()
}

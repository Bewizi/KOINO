//
//  NotificationView.swift
//  KOINO
//
//  Created by Toluwalase on 09/12/2026.
//

import SwiftUI

struct NotificationView: View {
    @Environment(\.dismiss) var dismiss
    var body: some View {
        VStack{
            header
            
            ScrollView(showsIndicators: false){
                VStack(alignment:.leading){
                    ForEach(notification){
                        notifications in
                        NotificationCardView(notification: notifications)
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
    
    private var header: some View {
        HStack {
            
            HStack(spacing: KoinoSpacing.md){
                Button{
                    dismiss()
                }label: {
                    ZStack{
                        Circle()
                            .fill(KoinoColor.onPrimary)
                            .stroke(KoinoColor.outlineVariant, lineWidth: 1)
                            .frame(width: 50)
                            .foregroundStyle(KoinoColor.onPrimary)
                        
                        Image(systemName: "arrow.backward")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 24)
                            .foregroundStyle(KoinoColor.onBackground)
                        
                    }
                }
                
                Text("Notifications")
                    .font(KoinoFont.headlineLarge)
                    .foregroundStyle(KoinoColor.onBackground)
            }
            
     

            Spacer()

            Text("Mark all as read")
                .font(KoinoFont.labelMedium)
                .foregroundStyle(KoinoColor.primary)
        }
    }
}



#Preview {
    NotificationView()
}

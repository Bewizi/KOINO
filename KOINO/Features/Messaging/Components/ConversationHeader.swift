//
//  ConversationHeader.swift
//  KOINO
//
//  Created by Toluwalase on 16/12/2026.
//

import SwiftUI

struct ConversationHeader: View {
    @Environment(\.dismiss) var dismiss
    let contactName: String
    var onReport: () -> Void = {}
    var body: some View {
        HStack{
            HStack(spacing: KoinoSpacing.md){
                //            back arrow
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
                
                
                HStack(spacing: KoinoSpacing.md){
                    ZStack(alignment: .bottomTrailing){
                        //                image
                        Image("profile")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 40)
                            .clipShape(Circle())
                        
                        Circle()
                            .frame(width: 10)
                            .foregroundStyle(KoinoColor.success)
                            .offset(x: -1, y: -5 )
                    }
                    
                    VStack(alignment: .leading){
                        //                name
                        Text(contactName)
                            .font(KoinoFont.labelLarge)
                            .foregroundStyle(KoinoColor.onBackground)
                        //                active
                        Text("Active now")
                            .font(KoinoFont.labelSmall)
                            .foregroundStyle(KoinoColor.onSurfaceVariant)
                    }
                }
            }
            Spacer()
            
            Button(action: onReport) {
                Image(systemName: "exclamationmark.circle")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 24)
                    .foregroundStyle(KoinoColor.onBackground)
            }
            .accessibilityLabel("Report or block \(contactName)")
            
            
        }
    }
}

#Preview {
    ConversationHeader(contactName: "Maya Lin")
}

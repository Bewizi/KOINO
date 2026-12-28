//
//  Header.swift
//  GROWTHKONNECT
//
//  Created by Toluwalase on 28/12/2026.
//

import SwiftUI

struct Header<Content: View>: View {
    //    let title: String
    let content: Content
    @Environment(\.dismiss) var dismiss
    var body: some View {
        ZStack {
            //            Text(title)
            //                .font(KoinoFont.headlineLarge)
            //                .foregroundStyle(KoinoColor.onBackground)
            
            content
            
            HStack {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "arrow.left")
                        .font(.system(size: 27, weight: .regular))
                        .foregroundStyle(KoinoColor.onBackground)
                        .frame(width: 50, height: 50)
                        .background(KoinoColor.surface)
                        .clipShape(Circle())
                        .overlay {
                            Circle()
                                .stroke(KoinoColor.outlineVariant, lineWidth: 1)
                        }
                }
                .accessibilityLabel("Back")
                
                Spacer()
            }
        }
        .frame(height: 50)
    }
}

#Preview {
    Header(content: Text("Privacy & Security")
        .font(KoinoFont.headlineLarge)
        .foregroundStyle(KoinoColor.onBackground))
}

//
//  PrivacySecurityView.swift
//  KOINO
//
//  Created by Toluwalase on 17/12/2026.
//

import SwiftUI

struct PrivacySecurityView: View {
    @Environment(\.dismiss) var dismiss
    var body: some View {
        VStack(alignment: .leading){
            header
            
            Text("Privacy & Security")
//                .navigationTitle("Privacy & Security")
        }
        .padding(.horizontal, KoinoSpacing.screenHorizontal)
        .padding(.vertical, KoinoSpacing.xxl)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .navigationBarBackButtonHidden(true)
        .background(KoinoColor.background.ignoresSafeArea())
    }
    
    private var header: some View {
        HStack {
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
                
                Spacer(minLength: 20)

            Text("Privacy & Security")
                .font(KoinoFont.titleLarge)
                .foregroundStyle(KoinoColor.onBackground)
        }
    }
}

#Preview {
    PrivacySecurityView()
}

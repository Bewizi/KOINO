//
//  VerifyEmailView.swift
//  KOINO
//
//  Created by Toluwalase on 12/12/2026.
//

import SwiftUI

struct VerifyEmailView: View {
    
    let numberOfFields: Int

    @State private var enterValue = Array(repeating: "", count: 6)
    @FocusState private var textFieldFocus: Int?
    @State private var oldValue = ""
    
    init(numberOfFields: Int){
        self.numberOfFields = numberOfFields
        
    }
    
    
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
            .padding(.bottom, KoinoSpacing.xxl)
            
            VStack(alignment: .leading, spacing: KoinoSpacing.xl){
                VStack(alignment: .leading, spacing: KoinoSpacing.sm){
                    Text("Verification code")
                        .font(KoinoFont.labelMedium)
                        .foregroundStyle(KoinoColor.onBackground)
                    
                    HStack(spacing: 12){
                        ForEach(0..<6, id: \.self) { index in
                            TextField("", text: $enterValue[index], onEditingChanged: { editing in
                                
                                if editing {
                                    oldValue = enterValue[index]
                                }})
                            .foregroundStyle(KoinoColor.onBackground)
                            .keyboardType(.numberPad)
                            .frame(width: 48, height: 48, alignment: .center)
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(KoinoColor.background)
                                    .stroke(KoinoColor.outlineVariant)
                            )
                            .multilineTextAlignment(.center)
                            .focused($textFieldFocus, equals: index)
                            .tag(index)
                            .onChange(of: enterValue[index]) {_, newValue in
                                if enterValue[index].count > 1 {
                                    
                                    let currentValue = Array(enterValue[index])
                                    
                                    if currentValue[0] == Character(oldValue){
                                        enterValue[index] = String(enterValue[index].suffix(1))
                                    }else{
                                        
                                        enterValue[index] = String(enterValue[index].prefix(1))
                                    }
                                }
                                
                                if !newValue.isEmpty{
                                    if index == numberOfFields - 1 {
                                        textFieldFocus = nil
                                    }else{
                                        textFieldFocus = (textFieldFocus ?? 0) + 1
                                    }
                                }else{
                                    textFieldFocus = (textFieldFocus ?? 0) - 1
                                }
                            }
                            
                        }
                    }
                }
                
                HStack{
                    Image(systemName: "checkmark.circle")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 20)
                        .foregroundStyle(KoinoColor.depths)
                    Text("Verification email resent. Check your inbox.")
                        .font(KoinoFont.bodyMedium)
                        .foregroundStyle(KoinoColor.depths)
                }
                .padding(KoinoSpacing.md)
                .frame(maxWidth: .infinity, alignment: .leading)
                .frame(height: 64)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(KoinoColor.successContainer)
                )
                
                Button("Verify Email"){}
                    .buttonStyle(KoinoPrimaryButtonStyle())
            }
            .koinoCard()
            .padding(.bottom, KoinoSpacing.xxl)
            
            VStack(spacing: KoinoSpacing.md){
                Text("Didn't receive the email?")
                    .font(KoinoFont.bodyMedium)
                    .foregroundStyle(KoinoColor.onSurfaceVariant)
                
                Button("Resend Verification Email") {
                    // Add profile navigation later
                }
                .buttonStyle(
                    KoinoPrimaryButtonStyle(
                        backgroundColor: KoinoColor.secondary,
                        foregroundStyle: KoinoColor.onSecondary
                    )
                )
                
                Text("Preview invalid code state")
                    .underline()
                    .font(KoinoFont.labelMedium)
                    .foregroundStyle(KoinoColor.onSurfaceVariant)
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
    VerifyEmailView(numberOfFields: 6)
}

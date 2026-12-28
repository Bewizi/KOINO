//
//  CreateNewPasswordView.swift
//  GROWTHKONNECT
//
//  Created by Toluwalase on 28/12/2026.
//

import SwiftUI

struct CreateNewPasswordView: View {
    @State private var password = ""
    @State private var confirmPassword = ""
    @FocusState private var focusedField: Field?
    @State private var isVisible = false
    @State private var passwordUpdate = false
    
    private enum Field { case  password, confirmation }
    
    var body: some View {
        VStack{
            Header(content:
                    HStack{
                Image("GK Logo")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 32)
                Text("GrowthKonnect")
                    .font(KoinoFont.titleLarge)
                    .foregroundStyle(KoinoColor.onBackground)
            })
            
            Spacer()
            
            if passwordUpdate{
                passwordUpdateContent
                
            }
            else{
                VStack(alignment: .leading, spacing: KoinoSpacing.xs){
                    Text("Create a New Password")
                        .font(KoinoFont.headlineLarge)
                        .foregroundStyle(KoinoColor.onBackground)
                    
                    Text("Choose a strong password to keep your GrowthKonnect account secure.")
                        .font(KoinoFont.bodyMedium)
                        .foregroundStyle(KoinoColor.onSurfaceVariant)
                        .lineHeight(.leading(increase: 8))
                }
                .padding(.bottom, KoinoSpacing.xxl)
                
                VStack{
                    passwordField(title: "New Password", text: $password, isVisible: $isVisible, field: .password)
                    
                    
                    
                    passwordField(title: "Confirm New Password", text: $confirmPassword, isVisible: $isVisible, field: .confirmation)
                }
                .padding(.bottom, KoinoSpacing.lg)
                
                Button{
                    passwordUpdate = true
                }label: {
                    Text("Reset Password")
                        .font(KoinoFont.labelLarge)
                }
                .buttonStyle(KoinoPrimaryButtonStyle())
            }
            Spacer()
        }
        .padding(.horizontal, KoinoSpacing.screenHorizontal)
        .padding(.vertical, KoinoSpacing.xxl)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .navigationBarBackButtonHidden(true)
        .background(KoinoColor.background.ignoresSafeArea())
        
 
    }
    @ViewBuilder
    private func passwordField(title: String, text: Binding<String>, isVisible: Binding<Bool>, field: Field) -> some View {
        AuthField(title: title) {
            HStack {
                Group {
                    if isVisible.wrappedValue {
                        TextField(title, text: text)
                            .foregroundStyle(KoinoColor.onBackground)
                    } else {
                        SecureField(title, text: text)
                            .foregroundStyle(KoinoColor.onBackground)
                    }
                }
                .textContentType(.newPassword)
                .focused($focusedField, equals: field)
                
                Button {
                    isVisible.wrappedValue.toggle()
                } label: {
                    Image(systemName: isVisible.wrappedValue ? "eye.slash" : "eye")
                        .foregroundStyle(KoinoColor.onSurfaceVariant)
                }
            }
        }
    }
    
    private var passwordUpdateContent: some View{
        VStack{
            
            ZStack{
                
                Circle()
                    .frame(width: 64)
                    .foregroundStyle(KoinoColor.successContainer)
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 28))
                    .foregroundStyle(KoinoColor.success)
            }
            .padding(.bottom, KoinoSpacing.lg)
            VStack(spacing: KoinoSpacing.sm){
                Text("Password Updated!")
                    .font(KoinoFont.headlineLarge)
                    .foregroundStyle(KoinoColor.onBackground)
                
                Text("Your password has been changed successfully. You can now sign in with your new password.")
                    .font(KoinoFont.bodyMedium)
                    .foregroundStyle(KoinoColor.onSurfaceVariant)
                    .lineHeight(.leading(increase: 8))
                    .multilineTextAlignment(.center)
                    .frame(width: 280)
            }
            .padding(.bottom, KoinoSpacing.xl)
            
            NavigationLink{
                LoginView()
            }label: {
                Text("Back to Login")
                    .font(KoinoFont.labelLarge)
            }
            .buttonStyle(KoinoPrimaryButtonStyle())
        }
        .padding(24)
        .koinoCard()
    }
    
    
}

#Preview {
    CreateNewPasswordView()
}

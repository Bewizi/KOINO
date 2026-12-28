//
//  ForgotPasswordView.swift
//  GROWTHKONNECT
//
//  Created by Toluwalase on 28/12/2026.
//

import SwiftUI

struct ForgotPasswordView: View {
    @State private var email = ""
    @FocusState private var focusedField: Field?
    private enum Field { case email}
    
    @State private var didSendResetLink = false
    
    var body: some View {
        VStack(alignment: .leading){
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
            
            
            if didSendResetLink {
                checkYourEmailContent
            }else{
                forgotPasswordContent
            }
            
            Spacer()
            
        }
        .padding(.horizontal, KoinoSpacing.screenHorizontal)
        .padding(.vertical, KoinoSpacing.xxl)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .navigationBarBackButtonHidden(true)
        .background(KoinoColor.background.ignoresSafeArea())
    }
    
    private var forgotPasswordContent: some View{
        VStack(alignment: .leading){
            VStack(alignment: .leading, spacing: KoinoSpacing.xs){
                Text("Forgot your password?")
                    .font(KoinoFont.headlineLarge)
                    .foregroundStyle(KoinoColor.onBackground)
                
                Text("Don't worry! It happens. Enter the email address associated with your GrowthKonnect account and we'll send you a link to reset your password.")
                    .font(KoinoFont.bodyMedium)
                    .foregroundStyle(KoinoColor.onSurfaceVariant)
                    .lineHeight(.leading(increase: 8))
            }
            .padding(.bottom, KoinoSpacing.xxl)
            
            AuthField(title: "Email Address"){
                TextField("hannah.kim@gracefellowship.org", text: $email)
                    .foregroundStyle(KoinoColor.onBackground)
                    .textInputAutocapitalization(.never)
                    .keyboardType(.emailAddress)
                    .textContentType(.emailAddress)
                    .focused($focusedField, equals: .email)
            }
            .padding(.bottom, KoinoSpacing.xl)
            
            Button{
                didSendResetLink = true
            }label: {
                Text("Send Reset Link")
                    .font(KoinoFont.labelLarge)
            }
            .buttonStyle(KoinoPrimaryButtonStyle())
            
        }
    }
    
    private var checkYourEmailContent: some View{
        VStack {
            
            ZStack{
                
                Circle()
                    .frame(width: 64)
                    .foregroundStyle(KoinoColor.secondary)
                Image(systemName: "envelope.badge")
                    .font(.system(size: 28))
                    .foregroundStyle(KoinoColor.onSecondary)
            }
            .padding(.bottom, KoinoSpacing.lg)
            
            VStack(spacing: KoinoSpacing.xs){
                Text("Check your email.")
                    .font(KoinoFont.headlineLarge)
                    .foregroundStyle(KoinoColor.onBackground)
                
                Text("We've sent a password reset link to your email address. Follow the instructions to create a new password.")
                    .font(KoinoFont.bodyMedium)
                    .foregroundStyle(KoinoColor.onSurfaceVariant)
                    .lineHeight(.leading(increase: 8))
                    .multilineTextAlignment(.center)
            }
            .padding(.bottom, KoinoSpacing.lg)
            
            HStack(spacing: KoinoSpacing.sm){
                Image(systemName: "envelope")
                    .foregroundStyle(KoinoColor.onSecondary)
                Text("hannah.kim@growthkonnect.org")
                    .font(KoinoFont.labelMedium)
                    .foregroundStyle(KoinoColor.onSecondary)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(KoinoColor.secondary)
            )
            
            VStack(alignment: .leading, spacing: KoinoSpacing.md){
                NavigationLink{
                    CreateNewPasswordView()
                }label: {
                    HStack{
                        Image(systemName: "envelope")
                        
                        Text("Open Email App")
                            .font(KoinoFont.labelLarge)
                        
                    }
                }
                .buttonStyle(KoinoPrimaryButtonStyle())
                
                
                Button{
                    
                }label: {
                    HStack{
                        Image(systemName: "arrow.clockwise")
                        
                        Text("Resend Reset Link")
                            .font(KoinoFont.labelLarge)
                        
                    }
                }
                .buttonStyle(KoinoPrimaryButtonStyle(
                    backgroundColor: KoinoColor.secondary,
                    foregroundStyle: KoinoColor.onSecondary
                ))
                
                Text("Didn't receive it? You can request a new link above.")
                    .font(KoinoFont.labelMedium)
                    .foregroundStyle(KoinoColor.onSurfaceVariant)
                    
            }
            .padding(.top, KoinoSpacing.xxl)
        }
    }
    
    
    
}

#Preview {
    ForgotPasswordView()
}

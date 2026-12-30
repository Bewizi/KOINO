//
//  VerifyEmailView.swift
//  KOINO
//
//  Created by Toluwalase on 12/12/2026.
//

import SwiftUI

struct VerifyEmailView: View {

    let numberOfFields: Int
    let user: AuthenticatedUser
    let token: String
    

    @State private var enterValue: [String]
    @FocusState private var textFieldFocus: Int?
    @State private var didResend = false
    @State private var errorMessage: String?
//    @State private var showsPendingApproval = false
    @State private var isLoading = false
    @State private var verifiedUser: AuthenticatedUser?
    

    
    init(
        numberOfFields: Int = 6,
        user:AuthenticatedUser,
        token: String
    ) {
        self.numberOfFields = numberOfFields
        self.user = user
        _enterValue = State(initialValue: Array(repeating: "", count: numberOfFields))
        self.token = token
    }

    private var isCodeComplete: Bool {
        enterValue.allSatisfy { $0.count == 1 }
    }
    
    var body: some View {
        VStack {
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
                Text("Enter the \(numberOfFields)-digit code we sent to \(Text(user.email).foregroundStyle(KoinoColor.onSurfaceVariant))")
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
                        ForEach(0..<numberOfFields, id: \.self) { index in
                            TextField("", text: $enterValue[index])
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
                            .onChange(of: enterValue[index]) { _, newValue in
                                let digit = newValue.filter(\.isNumber).prefix(1)
                                let trimmedValue = String(digit)

                                if enterValue[index] != trimmedValue {
                                    enterValue[index] = trimmedValue
                                    return
                                }

                                if !trimmedValue.isEmpty {
                                    textFieldFocus = index < numberOfFields - 1 ? index + 1 : nil
                                } else if index > 0 {
                                    textFieldFocus = index - 1
                                }
                            }
                        }
                    }
                }

                if let errorMessage {
                    AuthValidationMessage(message: errorMessage)
                }

                if didResend {
                    HStack {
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
                }

                Button {
                    guard isCodeComplete else {
                        errorMessage = "Enter the complete verification code."
                        return
                    }
                    
                    let code = enterValue.joined()
                    
                    Task{
                        isLoading = true
                        errorMessage = nil
                        
                        do {
                            let response = try await AuthenticatedService().verifyCode(
                                code: code,
                                token: token
                            )
                            verifiedUser = response.user
//                            showsPendingApproval = true
                        }catch{
                            errorMessage = error.localizedDescription
                        }
                        isLoading = false
                    }
                }
                label:{
                    if isLoading {
                        ProgressView()
                    }else{
                        Text("Verify Email")
                    }
                }
                    .buttonStyle(KoinoPrimaryButtonStyle())
            }
            .koinoCard()
            .padding(.bottom, KoinoSpacing.xxl)
            
            VStack(spacing: KoinoSpacing.md){
                Text("Didn't receive the email?")
                    .font(KoinoFont.bodyMedium)
                    .foregroundStyle(KoinoColor.onSurfaceVariant)
                
                Button{
                    errorMessage = nil
                    Task{
                        isLoading = true
                        do{
                            try await AuthenticatedService().resendVerificationCode(token:token)
                            didResend = true
                            enterValue = Array(repeating: "", count: numberOfFields)
                        }
                        catch{
                            errorMessage = error.localizedDescription
                        }
                        isLoading = false
                    }
                    
                }label:{
                    if isLoading{
                        ProgressView()
                    }else{
                        Text("Resend Verification Email")
                    }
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
        .navigationDestination(item: $verifiedUser) { user in
                            NavigationBar(user: user, token: token)
        }
        .background(KoinoColor.background.ignoresSafeArea())
    }
}

#Preview {
    VerifyEmailView(numberOfFields: 6, user: AuthenticatedUser(id: "preview-id", avatarUrl: nil, fullName: "Hannah Kim", email: "hannah@example.com", phoneNumber: nil), token: "preview-token")
}

import SwiftUI

struct PendingApprovalView: View {
    let user: AuthenticatedUser

    @Environment(\.dismiss) private var dismiss
    @State private var showsPendingAlert = false
    @State private var showsNavigationBar = false

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                KoinoBrandHeader()

                PendingApprovalIllustration()
                    .padding(.top, 74)

                HStack{
                    Image(systemName: "clock")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 16)
                    
                    Text("Pending Approval")
                        .font(KoinoFont.labelMedium)
                }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 8)
                    .foregroundStyle(KoinoColor.onSecondary)
                    .background(KoinoColor.secondary)
                    .clipShape(Capsule())
                    .padding(.top, 40)
                    .padding(.bottom, 20)

                VStack(spacing: KoinoSpacing.md){
                    Text("Your registration is in!")
                        .font(KoinoFont.headlineLarge)
                        .foregroundStyle(KoinoColor.onBackground)
                        .multilineTextAlignment(.center)
                    
                    Text("To keep Koino a safe, private space for our church youth fellowship, a community administrator reviews every new account before you can enter.")
                        .font(KoinoFont.bodyMedium)
                        .foregroundStyle(KoinoColor.onSurfaceVariant)
                        .multilineTextAlignment(.center)
                        .lineSpacing(7)
                        .lineHeight(.leading(increase: 8))
                }

                PendingUserCard(user: user)
                    .padding(.top, 20)

                VStack(spacing: 12) {
                    Button("Continue to Home") {
                        // The home area remains protected until an administrator approves the account.
                        showsPendingAlert = false
                    }
                    .buttonStyle(KoinoPrimaryButtonStyle())
                    .navigationDestination(isPresented: $showsNavigationBar){
                        NavigationBar(user: user, token: "")
                            .navigationBarBackButtonHidden(true)
                    }

                    Button {
                        dismiss()
                    } label: {
                        Label("Sign Out", systemImage: "rectangle.portrait.and.arrow.right")
                    }
                    .buttonStyle(PendingSecondaryButtonStyle())
                }
                .padding(.top, 64)
            }
            .padding(.horizontal, KoinoSpacing.screenHorizontal)
            .padding(.bottom, KoinoSpacing.xxxl)
        }
        .background(KoinoColor.background.ignoresSafeArea())
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .alert("Still pending approval", isPresented: $showsPendingAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("We'll notify you by email once a community administrator approves your account.")
        }
    }
}


private struct KoinoBrandHeader: View {
    var body: some View {
        HStack(spacing: 16) {
            Image("GK Logo")
                .resizable()
                .scaledToFit()
                .frame(width: 40)

            Text("Growth Konnect")
                .font(KoinoFont.headlineMedium)
                .foregroundStyle(KoinoColor.onBackground)
        }
        .frame(maxWidth: .infinity)
    }
}


private struct PendingApprovalIllustration: View {
    var body: some View {
        ZStack {
           

            Circle()
                .fill(KoinoColor.secondary)
                .frame(width: 124, height: 124)
                .offset(x: -88, y: -42)

            Circle()
                .fill(KoinoColor.success.opacity(0.75))
                .frame(width: 96, height: 96)
                .offset(x: 92, y: -46)

            RoundedRectangle(cornerRadius: 48, style: .continuous)
                .fill(KoinoColor.primary.opacity(0.9))
                .frame(width: 112, height: 112)
                .rotationEffect(.degrees(-16))
                .offset(x: 74, y: 46)

            Circle()
                .fill(KoinoColor.primaryHover.opacity(0.82))
                .frame(width: 106, height: 106)
                .offset(x: -82, y: 58)

            Circle()
                .fill(KoinoColor.success.opacity(0.72))
                .frame(width: 78, height: 78)
                .offset(x: 0, y: 74)

            Circle()
                .fill(KoinoColor.surface.opacity(0.7))
                .frame(width: 160, height: 160)
                .blur(radius: 2)

            Image(systemName: "envelope.fill")
                .font(.system(size: 126, weight: .bold))
                .foregroundStyle(
                    LinearGradient(
                        colors: [KoinoColor.primary, KoinoColor.primaryHover],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .shadow(color: KoinoColor.primary.opacity(0.35), radius: 18, y: 8)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 220)
        .clipped()
        .koinoCard()
    }
}

private struct PendingUserCard: View {
    let user: AuthenticatedUser

    var body: some View {
        HStack(spacing: 20) {
            ZStack {
                Circle()
                    .fill(KoinoColor.secondary)

                Image(systemName: "checkmark.shield")
                    .font(.system(size: 22, weight: .medium))
                    .foregroundStyle(KoinoColor.onSecondary)
            }
            .frame(width: 44, height: 44)

            VStack(alignment: .leading, spacing: 6) {
                Text("\(user.fullName) • Grace Youth")
                    .font(KoinoFont.labelLarge)
                    .foregroundStyle(KoinoColor.onBackground)

                Text("We'll notify you by email once approved.")
                    .font(KoinoFont.bodyMedium)
                    .foregroundStyle(KoinoColor.onSurfaceVariant)
                    .lineSpacing(3)
            }

            Spacer(minLength: 0)
        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(KoinoColor.surface)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(KoinoColor.outlineVariant, lineWidth: 1)
        }
        .shadow(color: KoinoColor.onBackground.opacity(0.04), radius: 6, y: 2)
    }
}

private struct PendingSecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(KoinoFont.bodyEmphasized)
            .foregroundStyle(KoinoColor.onBackground)
            .frame(maxWidth: .infinity)
            .padding(.vertical, KoinoSpacing.xl)
            .background(KoinoColor.surface)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .stroke(KoinoColor.outlineVariant, lineWidth: 1)
            }
            .opacity(configuration.isPressed ? 0.82 : 1)
    }
}

#Preview {
    NavigationStack {
        PendingApprovalView(
            user: AuthenticatedUser(id: "preview-id", avatarUrl: nil, fullName: "Hannah Kim", email: "hannah@example.com", phoneNumber: nil),
        )
    }
}

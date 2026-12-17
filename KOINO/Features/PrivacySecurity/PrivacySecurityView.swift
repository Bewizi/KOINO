//
//  PrivacySecurityView.swift
//  KOINO
//
//  Created by Toluwalase on 17/12/2026.
//

import SwiftUI

struct PrivacySecurityView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var isProfileVisible = true
    @State private var showingDeleteConfirmation = false

    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: KoinoSpacing.xxl) {
                header

                settingsSection(
                    title: "Account Security",
                    card: PrivacySecurityCard(rows: accountSecurityRows)
                )

                settingsSection(
                    title: "Privacy",
                    card: privacyRowsCard
                )

                privacyInformation

                settingsSection(
                    title: "Account Management",
                    card: PrivacySecurityCard(rows: [deleteAccountRow])
                )
            }
            .padding(.bottom, KoinoSpacing.lg)
        }
        .padding(.horizontal, KoinoSpacing.screenHorizontal)
        .padding(.top, KoinoSpacing.xxl)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .navigationBarBackButtonHidden(true)
        .background(KoinoColor.background.ignoresSafeArea())
        .alert("Delete account?", isPresented: $showingDeleteConfirmation) {
            Button("Cancel", role: .cancel) {}
            Button("Delete", role: .destructive) {}
        } message: {
            Text("This will permanently remove your profile and messages.")
        }
    }

    private var header: some View {
        ZStack {
            Text("Privacy & Security")
                .font(KoinoFont.headlineLarge)
                .foregroundStyle(KoinoColor.onBackground)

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

    private var accountSecurityRows: [PrivacySecurityRowModel] {
        [
            PrivacySecurityRowModel(
                icon: "lock",
                title: "Change Password",
                subtitle: "Update your password via email",
                accessory: .chevron
            ),
            PrivacySecurityRowModel(
                icon: "checkmark.shield",
                title: "Account Security Information",
                subtitle: "Signed in as hannah.kim@gracefellowship.org. Email verification is active."
            )
        ]
    }

    private var privacyRowsCard: some View {
        PrivacySecurityCard(rows: [
            PrivacySecurityRowModel(
                icon: "nosign",
                title: "Blocked Members",
                subtitle: "No members currently blocked",
                tint: KoinoColor.onSurfaceVariant,
                accessory: .chevron
            ),
            PrivacySecurityRowModel(
                icon: "eye",
                title: "Account Visibility",
                subtitle: "Show profile in fellowship directory",
                accessory: .checkmark(isOn: isProfileVisible),
                action: { isProfileVisible.toggle() }
            )
        ])
    }

    private var deleteAccountRow: PrivacySecurityRowModel {
        PrivacySecurityRowModel(
            icon: "trash.square",
            title: "Delete Account",
            subtitle: "Permanently remove your profile and messages",
            tint: KoinoColor.error,
            accessory: .chevron,
            action: { showingDeleteConfirmation = true }
        )
    }

    private var privacyInformation: some View {
        HStack(alignment: .top, spacing: KoinoSpacing.lg) {
            Image(systemName: "shield")
                .font(.system(size: 25, weight: .medium))
                .foregroundStyle(KoinoColor.onSecondary)
                .frame(width: 48, height: 48)
                .background(KoinoColor.surface)
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: KoinoSpacing.sm) {
                Text("Privacy Information")
                    .font(KoinoFont.titleLarge)
                    .foregroundStyle(KoinoColor.onSecondary)

                Text("Your phone number and email address are never shown to other members in the directory, profiles, or chats.")
                    .font(KoinoFont.bodyLarge)
                    .foregroundStyle(KoinoColor.onSecondary)
                    .lineSpacing(4)
                    .multilineTextAlignment(.leading)
            }
        }
        .padding(KoinoSpacing.xxl)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(KoinoColor.secondary)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(KoinoColor.outlineVariant, lineWidth: 1)
        }
    }

    private func settingsSection<Content: View>(title: String, card: Content) -> some View {
        VStack(alignment: .leading, spacing: KoinoSpacing.md) {
            Text(title)
                .font(KoinoFont.titleLarge)
                .foregroundStyle(KoinoColor.onSurfaceVariant)

            card
        }
    }
}

#Preview {
    NavigationStack {
        PrivacySecurityView()
    }
}

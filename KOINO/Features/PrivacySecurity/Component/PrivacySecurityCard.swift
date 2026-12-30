//
//  PrivacySecurityCard.swift
//  KOINO
//
//  Created by Toluwalase on 17/12/2026.
//

import SwiftUI

struct PrivacySecurityRowModel: Identifiable {
    enum Accessory {
        case chevron
        case checkmark(isOn: Bool)
        case none
    }

    let id: String
    let icon: String
    let title: String
    let subtitle: String?
    let tint: Color
    let accessory: Accessory
    let action: (() -> Void)?

    init(
        icon: String,
        title: String,
        subtitle: String? = nil,
        tint: Color = KoinoColor.primary,
        accessory: Accessory = .none,
        id: String? = nil,
        action: (() -> Void)? = nil
    ) {
        self.id = id ?? title
        self.icon = icon
        self.title = title
        self.subtitle = subtitle
        self.tint = tint
        self.accessory = accessory
        self.action = action
    }
}

struct PrivacySecurityCard: View {
    let rows: [PrivacySecurityRowModel]

    init(rows: [PrivacySecurityRowModel]) {
        self.rows = rows
    }

    var body: some View {
        VStack(spacing: 0) {
            ForEach(Array(rows.enumerated()), id: \.element.id) { index, row in
                if row.title == "Change Password"{
                    NavigationLink{
                        CreateNewPasswordView()
                    }label:{
                        rowView(row)
                    }
                    
                }else{
                    rowView(row)
                }
                

                if index < rows.count - 1 {
                    Divider()
                }
            }
        }
        .background(KoinoColor.surface)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(KoinoColor.outlineVariant, lineWidth: 1)
        }
        .shadow(color: KoinoColor.onBackground.opacity(0.04), radius: 5, y: 2)
    }

    @ViewBuilder
    private func rowView(_ row: PrivacySecurityRowModel) -> some View {
        if let action = row.action {
            Button(action: action) {
                rowContent(row)
            }
            .buttonStyle(.plain)
        } else {
            rowContent(row)
        }
    }

    private func rowContent(_ row: PrivacySecurityRowModel) -> some View {
        HStack(alignment: .center, spacing: KoinoSpacing.lg) {
            Image(systemName: row.icon)
                .font(.system(size: 25, weight: .medium))
                .foregroundStyle(row.tint)
                .frame(width: 32)

            VStack(alignment: .leading, spacing: KoinoSpacing.xs) {
                Text(row.title)
                    .font(KoinoFont.titleLarge)
                    .foregroundStyle(row.tint == KoinoColor.error ? KoinoColor.error : KoinoColor.onSurface)
                    .multilineTextAlignment(.leading)

                if let subtitle = row.subtitle {
                    Text(subtitle)
                        .font(KoinoFont.bodyLarge)
                        .foregroundStyle(row.tint == KoinoColor.error ? KoinoColor.error : KoinoColor.onSurfaceVariant)
                        .lineSpacing(3)
                        .multilineTextAlignment(.leading)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            accessoryView(row.accessory, tint: row.tint)
        }
        .padding(.horizontal, KoinoSpacing.xxl)
        .padding(.vertical, KoinoSpacing.lg)
        .contentShape(Rectangle())
    }

    @ViewBuilder
    private func accessoryView(_ accessory: PrivacySecurityRowModel.Accessory, tint: Color) -> some View {
        switch accessory {
        case .chevron:
            Image(systemName: "chevron.right")
                .font(.system(size: 20, weight: .semibold))
                .foregroundStyle(tint == KoinoColor.error ? KoinoColor.error : KoinoColor.onSurfaceVariant)
        case let .checkmark(isOn):
            Image(systemName: isOn ? "checkmark" : "xmark")
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(KoinoColor.onPrimary)
                .frame(width: 44, height: 44)
                .background(isOn ? KoinoColor.primary : KoinoColor.outline)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        case .none:
            EmptyView()
        }
    }
}

#Preview {
    PrivacySecurityCard(rows: [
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
    ])
    .padding()
    .background(KoinoColor.background)
}

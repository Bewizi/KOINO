//
//  MemberDetailView.swift
//  KOINO
//
//  Created by Toluwalase on 18/12/2026.
//

import SwiftUI

struct MemberDetailView: View {
    @Environment(\.dismiss) var dismiss
    let member: Member
    
    var body: some View {
        VStack(spacing: KoinoSpacing.xl){
            header
            ScrollView(showsIndicators: false){
                VStack(spacing: KoinoSpacing.xl){
                    memberSummaryCard
                    aboutSection
                    involvementSection
                    safetyActions
                }
            }
            
            
        }
        .padding(.horizontal, KoinoSpacing.screenHorizontal)
        .padding(.vertical, KoinoSpacing.xxl)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .navigationBarBackButtonHidden(true)
        .background(KoinoColor.background.ignoresSafeArea())
    }
    
    private var header: some View {
        ZStack {
            Text("Member Profile")
                .font(KoinoFont.titleLarge)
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
    
    private var memberSummaryCard: some View {
        VStack(spacing:KoinoSpacing.lg){
            ZStack(alignment: .bottomTrailing){
                ZStack{
                    Circle()
                        .fill(KoinoColor.secondary)
                        .frame(width: 120)
                    
                    Image(member.imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 112)
                        .clipShape(Circle())
                }
                
                Circle()
                    .fill(member.isOnline ? KoinoColor.success : Color.clear)
                    .frame(width: 16)
                    .offset(x: -10, y: -18)
            }
            
            VStack(spacing: KoinoSpacing.xs){
                Text(member.name)
                    .font(KoinoFont.headlineLarge)
                    .foregroundStyle(KoinoColor.onSurface)
                
                Text("Grace Youth Fellowship")
                    .font(KoinoFont.bodyMedium)
                    .foregroundStyle(KoinoColor.onSurfaceVariant)
                    .lineHeight(.leading(increase: 8))
                    .multilineTextAlignment(.center)
                
                Text("Member since March 2023")
                    .font(KoinoFont.labelMedium)
                    .foregroundStyle(KoinoColor.onSecondary)
                    .padding(.horizontal, KoinoSpacing.md)
                    .padding(.vertical, KoinoSpacing.xs)
                    .background(
                        RoundedRectangle(cornerRadius: 100)
                            .fill(KoinoColor.secondary)
                    )
            }
            
            NavigationLink{
                ConversationView(contactName: member.name)
            }label: {
                HStack{
                    Image(systemName: "message")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 20)
        
                    Text("Start Conversation")
                        .font(KoinoFont.labelLarge)
                    
                }            }
                .buttonStyle(KoinoPrimaryButtonStyle(
                    foregroundStyle: KoinoColor.surface
                ))
        }
        .padding(.vertical, KoinoSpacing.xl)
        .frame(maxWidth: .infinity)
        .koinoCard()
    }
    
    private var aboutSection: some View{
        VStack(alignment: .leading, spacing: KoinoSpacing.sm){
            Text("About")
                .font(KoinoFont.titleMedium)
                .foregroundStyle(KoinoColor.onBackground)
            Text(member.about)
                .font(KoinoFont.bodyMedium)
                .foregroundStyle(KoinoColor.onSurfaceVariant)
                .lineHeight(.leading(increase: 8))
        }
        .frame(maxWidth: .infinity)
        .koinoCard()
    }
    
    private var involvementSection: some View {
        VStack(alignment: .leading){
            Text("Involved in")
                .font(KoinoFont.labelLarge)
                .foregroundStyle(KoinoColor.onBackground)
            
            FlowLayout(horizontalSpacing: KoinoSpacing.sm, verticalSpacing: KoinoSpacing.sm) {
                ForEach(["Tuesday Small Group", "Hospitality Team", "Trail Walks"], id: \.self) { involvement in
                    Text(involvement)
                        .font(KoinoFont.bodyMedium)
                        .foregroundStyle(KoinoColor.onSurface)
                        .padding(.horizontal, KoinoSpacing.lg)
                        .padding(.vertical, KoinoSpacing.sm)
                        .background(KoinoColor.surfaceContainerLow)
                        .clipShape(Capsule())
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .koinoCard()
    }
    
    private var safetyActions: some View{
        VStack{
            HStack(spacing: KoinoSpacing.lg) {
                Image(systemName: "flag")
                    .font(.system(size: 22))
                    .foregroundStyle(KoinoColor.onSurfaceVariant)
                    .frame(width: 28)
                
                Text("Report Member")
                    .font(KoinoFont.titleLarge)
                    .foregroundStyle( KoinoColor.onSurfaceVariant)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(KoinoColor.onSurfaceVariant)
            }
            .padding(.horizontal, KoinoSpacing.xxl)
            .frame(height: 72)
            
            Divider()
            
            HStack(spacing: KoinoSpacing.lg) {
                Image(systemName: "nosign")
                    .font(.system(size: 22))
                    .foregroundStyle(KoinoColor.error)
                    .frame(width: 28)
                
                Text("Block Member")
                    .font(KoinoFont.titleLarge)
                    .foregroundStyle(KoinoColor.error)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(KoinoColor.error)
            }
            .padding(.horizontal, KoinoSpacing.xxl)
            .frame(height: 72)
            
            
        }
        .koinoCard()
    }
    
    
}

private struct FlowLayout: Layout {
    var horizontalSpacing: CGFloat = 8
    var verticalSpacing: CGFloat = 8
    
    func sizeThatFits(
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) -> CGSize {
        let rows = makeRows(proposal: proposal, subviews: subviews)
        let width = proposal.width ?? rows.map(\.width).max() ?? 0
        let height = rows.reduce(0) { $0 + $1.height }
        + CGFloat(max(0, rows.count - 1)) * verticalSpacing
        
        return CGSize(width: width, height: height)
    }
    
    func placeSubviews(
        in bounds: CGRect,
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) {
        let rows = makeRows(proposal: ProposedViewSize(width: bounds.width, height: bounds.height), subviews: subviews)
        var y = bounds.minY
        
        for row in rows {
            var x = bounds.minX
            
            for index in row.indices {
                let size = subviews[index].sizeThatFits(.unspecified)
                subviews[index].place(
                    at: CGPoint(x: x, y: y),
                    anchor: .topLeading,
                    proposal: ProposedViewSize(size)
                )
                x += size.width + horizontalSpacing
            }
            
            y += row.height + verticalSpacing
        }
    }
    
    private func makeRows(proposal: ProposedViewSize, subviews: Subviews) -> [Row] {
        let availableWidth = proposal.width ?? .greatestFiniteMagnitude
        var rows: [Row] = []
        var current = Row()
        
        for index in subviews.indices {
            let size = subviews[index].sizeThatFits(.unspecified)
            let proposedWidth = current.width == 0
            ? size.width
            : current.width + horizontalSpacing + size.width
            
            if proposedWidth > availableWidth, !current.indices.isEmpty {
                rows.append(current)
                current = Row()
            }
            
            current.indices.append(index)
            current.width = current.width == 0
            ? size.width
            : current.width + horizontalSpacing + size.width
            current.height = max(current.height, size.height)
        }
        
        if !current.indices.isEmpty {
            rows.append(current)
        }
        
        return rows
    }
    
    private struct Row {
        var indices: [Int] = []
        var width: CGFloat = 0
        var height: CGFloat = 0
    }
}

#Preview {
    MemberDetailView(member: members[0])
}

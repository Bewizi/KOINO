//
//  ProfileView.swift
//  KOINO
//
//  Created by Toluwalase on 09/12/2026.
//

import SwiftUI

struct ProfileView: View {
    @State private var showPrivacySecurity = false
    var body: some View {
        ScrollView(.vertical, showsIndicators: false){
            VStack(spacing: KoinoSpacing.xl){
                VStack(spacing:KoinoSpacing.lg){
                    Image("profile")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 112)
                        .clipShape(Circle())
                    
                    VStack(spacing: KoinoSpacing.xs){
                        Text("Maya Lin")
                            .font(KoinoFont.headlineLarge)
                            .foregroundStyle(KoinoColor.onSurface)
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
                    
                    Text("Small group host & industrial design student. Always down for iced matcha, acoustic worship nights, and Saturday morning trail\n walks with the crew.")
                        .font(KoinoFont.bodyMedium)
                        .foregroundStyle(KoinoColor.onSurfaceVariant)
                        .lineHeight(.leading(increase: 8))
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity)
                .koinoCard()
                
                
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
                
                VStack(spacing: 0) {
                    ForEach(accountItems) { item in
                        Button {
                            handleTap(item)
                        } label: {
                            ProfileMenuRow(item: item)
                        }
                        
                        if item.id != accountItems.last?.id {
                            Divider()
                        }
                    }
                }
                .background(KoinoColor.surface)
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .overlay {
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(KoinoColor.outlineVariant)
                }
                
                
                VStack(spacing: 0) {
                    ForEach(memberActions) { item in
                        Button {
                            //                        handleTap(item)
                        } label: {
                            ProfileMenuRow(item: item)
                        }
                        
                        if item.id != accountItems.last?.id {
                            Divider()
                        }
                    }
                }
                .background(KoinoColor.surface)
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .overlay {
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(KoinoColor.outlineVariant)
                }
            }
            
        }
        .navigationDestination(isPresented: $showPrivacySecurity) {
            PrivacySecurityView()
                .navigationBarBackButtonHidden()
        }
        .padding(.horizontal, KoinoSpacing.screenHorizontal)
        .padding(.vertical, KoinoSpacing.xxl)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .navigationBarBackButtonHidden(true)
        .background(KoinoColor.background.ignoresSafeArea())
        
    }
    
    private func handleTap(_ item: ProfileMenuItem) {
        switch item.title {
        case "Privacy & Security":
            showPrivacySecurity = true
            
        default:
            break
        }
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
    ProfileView()
}

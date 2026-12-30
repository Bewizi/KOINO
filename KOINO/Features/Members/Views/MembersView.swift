//
//  MembersView.swift
//  KOINO
//
//  Created by Toluwalase on 09/12/2026.
//

import SwiftUI

struct MembersView: View {
    @State private var searchText = ""

    var body: some View {
        VStack(alignment: .leading){
            header
            searchField
                .padding(.bottom, KoinoSpacing.lg)
            ScrollView(showsIndicators: false) {
                ForEach(searchResults) { member in
                    MemberCard(member: member)
                }
//                .searchable(text: $searchText)
            }
            
        }
        .padding(.horizontal, KoinoSpacing.screenHorizontal)
        .padding(.vertical, KoinoSpacing.xxl)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .navigationBarBackButtonHidden(true)
        .background(KoinoColor.background.ignoresSafeArea())
    }
    
    private  var searchResults: [Member] {
        if searchText.isEmpty{
            return members
        }else{
            return members.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        }
    }
    
    private var header: some View {
        HStack {
            Text("Members")
                .font(KoinoFont.displayLarge)
                .foregroundStyle(KoinoColor.onBackground)
            
            Spacer()
            
            Text("\(members.count) in fellowship")
                .font(KoinoFont.bodyLarge)
                .foregroundStyle(KoinoColor.onSurfaceVariant)
        }
    }
    
    private var searchField: some View {
        HStack(spacing: KoinoSpacing.lg) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 24))
                .foregroundStyle(KoinoColor.onSurfaceVariant)
            
            TextField("Search members by name...", text: $searchText)
                .font(KoinoFont.bodyLarge)
        }
        .padding(.horizontal, KoinoSpacing.xxl)
        .frame(height: 58)
        .background(KoinoColor.surface)
        .clipShape(Capsule())
        .overlay {
            Capsule()
                .stroke(KoinoColor.outlineVariant, lineWidth: 1)
        }
    }
    
    
}

#Preview {
    MembersView()
}

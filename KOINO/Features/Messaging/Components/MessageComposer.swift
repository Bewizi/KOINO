//
//  MessageComposer.swift
//  KOINO
//
//  Created by Toluwalase on 16/12/2026.
//

import SwiftUI

struct MessageComposer: View {
    @Binding var text: String
    let onSend: () -> Void
    
    var canSend: Bool {
        !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    var body: some View {
        HStack {
            TextField("Write a message...", text: $text)
                .foregroundStyle(KoinoColor.onBackground)
                .padding()
                .background(KoinoColor.surfaceContainerLow)
                .clipShape(Capsule())
            
            Button {
                onSend()
            } label: {
                Image(systemName: "paperplane")
                    .foregroundStyle(KoinoColor.onPrimary)
                    .frame(width: 44, height: 44)
                    .background(KoinoColor.primary)
                    .clipShape(Circle())
            }
            .disabled(!canSend)
        }
    }
}

#Preview {
    MessageComposer(
        text: .constant("hello how are you doing"),
        onSend: {}
    )
}

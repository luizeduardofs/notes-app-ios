//
//  NoteComponent.swift
//  NotesApp
//
//  Created by Luiz Eduardo Floriano Silva on 06/10/25.
//

import SwiftUI

struct NoteComponent: View {
    var title: String
    var content: String
    var createdAt: Date
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 10){
                Text(title)
                    .font(.system(.title3, design: .rounded, weight: .bold))
                Text(content.prefix(20))
                    .font(.system(.subheadline, design: .rounded))
                    .foregroundStyle(.gray)
            }
            Spacer()
            Text(createdAt, format: .dateTime.day().month().year())
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
        )
    }
}

#Preview {
    NoteComponent(title: "Title", content: "Content description", createdAt: Date.now)
}

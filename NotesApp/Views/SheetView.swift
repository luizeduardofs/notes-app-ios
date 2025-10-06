//
//  SheetView.swift
//  NotesApp
//
//  Created by Luiz Eduardo Floriano Silva on 06/10/25.
//

import SwiftUI

struct SheetView: View {
    @Binding var showAddSheet: Bool
    @Binding var noteTitle: String
    @Binding var noteContent: String
    
    @ObservedObject private var viewModel = NotesViewModel.shared
    
    var body: some View {
        NavigationView {
            VStack(spacing: 32) {
                VStack(alignment: .leading) {
                    Text("Title")
                        .font(.headline)
                    TextField(text: $noteTitle) {
                        Text("Type a note title")
                    }
                    .textFieldStyle(.roundedBorder)
                }
                VStack(alignment: .leading) {
                    Text("Content")
                        .font(.headline)
                    TextField(text: $noteContent) {
                        Text("Type a note content")
                    }
                    .textFieldStyle(.roundedBorder)
                }
                
                Button {
                    withAnimation{
                        viewModel.addNote(title: noteTitle, content: noteContent)
                        noteTitle = ""
                        noteContent = ""
                        showAddSheet = false
                    }
                } label: {
                    Text("Add a new note")
                }
                .buttonStyle(.bordered)
                
                Spacer()
                
            }
            .padding()
            .navigationTitle("Add a note")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    SheetView(showAddSheet: .constant(true), noteTitle: .constant("My title"), noteContent: .constant("Contente description"))
}

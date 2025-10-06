//
//  ContentView.swift
//  NotesApp
//
//  Created by Luiz Eduardo Floriano Silva on 05/10/25.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject private var viewModel = NotesViewModel.shared
    
    @State private var showAddSheet: Bool = false
    @State private var noteTitle: String = ""
    @State private var noteContent: String = ""
    
    var body: some View {
        NavigationView {
            VStack {
                if !viewModel.notes.isEmpty {
                    List {
                        ForEach(viewModel.notes, id: \.id) { note in
                            NavigationLink {
                                NoteView(note: note)
                            } label: {
                                NoteComponent(title: note.title, content: note.content, createdAt: note.createdAt)
                            }
                            .navigationLinkIndicatorVisibility(.hidden)
                        }
                        .listRowInsets(EdgeInsets(top: 5, leading: 20, bottom: 5, trailing: 20))
                        .listRowSeparator(.hidden)
                        .buttonStyle(.plain)
                    }
                    .listStyle(.plain)
                } else {
                    Image(systemName: "folder.fill.badge.questionmark")
                        .font(.system(size: 44))
                    Text("No Notes Found...")
                        .font(.system(size: 28, design: .rounded))
                }
                
            }
            .navigationTitle("Notes App")
            .toolbar {
                ToolbarItem(placement: .bottomBar) {
                    Button {
                        withAnimation{
                            showAddSheet = true
                        }
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 50)
                            .symbolRenderingMode(.hierarchical)
                    }
                    .labelStyle(.iconOnly)
                }
            }
            .sheet(isPresented: $showAddSheet) {
                SheetView(showAddSheet: $showAddSheet, noteTitle: $noteTitle, noteContent: $noteContent)
            }
        }
    }
}

#Preview("ContentView") {
    ContentView()
        .onAppear{
            if NotesViewModel.shared.notes.isEmpty {
                NotesViewModel.shared.addNote(title: "My title", content: "My content")
            }
        }
}

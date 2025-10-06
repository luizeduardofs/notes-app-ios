//
//  NotesViewModel.swift
//  NotesApp
//
//  Created by Luiz Eduardo Floriano Silva on 05/10/25.
//

import Foundation
internal import Combine

final class NotesViewModel: ObservableObject {
    static let shared = NotesViewModel()
    
    @Published var notes: [Note] = []
    
    @MainActor
    func addNote(title: String, content: String) {
        let newNote = Note(title: title, content: content, createdAt: Date.now)
        
        notes.append(newNote)
    }
    
    @MainActor
    func deleteNote(_ noteId: UUID) {
        notes.removeAll { note in
            note.id == noteId
        }
    }
}

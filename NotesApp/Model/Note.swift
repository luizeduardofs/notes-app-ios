//
//  Note.swift
//  NotesApp
//
//  Created by Luiz Eduardo Floriano Silva on 05/10/25.
//

import Foundation

struct Note {
    let id: UUID = UUID()
    var title: String
    var content: String
    var createdAt: Date
}

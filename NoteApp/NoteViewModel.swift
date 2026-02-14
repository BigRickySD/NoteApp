//
//  NoteViewModel.swift
//  NoteApp
//
//  Created by Ricky Bryce on 2/12/26.
//

import Foundation
import Combine
import SwiftUI

@MainActor
final class NoteViewModel: ObservableObject {
    @Published var notes: [Note] = []

    private let fileName = "notes.json"

    init() {
        loadNotes()
    }

    func addNote(title: String, content: String) {
        let t = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let c = content.trimmingCharacters(in: .whitespacesAndNewlines)
        if t.isEmpty && c.isEmpty { return }

        notes.append(Note(title: t, content: c, isCompleted: false))
        saveNotes()
    }

    func updateNote(_ note: Note, title: String, content: String) {
        guard let i = notes.firstIndex(where: { $0.id == note.id }) else { return }
        notes[i].title = title.trimmingCharacters(in: .whitespacesAndNewlines)
        notes[i].content = content.trimmingCharacters(in: .whitespacesAndNewlines)
        saveNotes()
    }

    func deleteNotes(at offsets: IndexSet) {
        notes.remove(atOffsets: offsets)
        saveNotes()
    }

    func toggleCompleted(_ note: Note) {
        guard let i = notes.firstIndex(where: { $0.id == note.id }) else { return }
        notes[i].isCompleted.toggle()
        saveNotes()
    }
    
    func deleteNoteById(_ id: UUID) {
        notes.removeAll { $0.id == id }
        saveNotes()
    }

    private func fileURL() -> URL {
        let dir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        return dir.appendingPathComponent(fileName)
    }

    private func saveNotes() {
        do {
            let data = try JSONEncoder().encode(notes)
            try data.write(to: fileURL(), options: [.atomic])
        } catch {
            print("Save failed:", error)
        }
    }

    private func loadNotes() {
        let url = fileURL()
        guard FileManager.default.fileExists(atPath: url.path) else { return }

        do {
            let data = try Data(contentsOf: url)
            notes = try JSONDecoder().decode([Note].self, from: data)
        } catch {
            print("Load failed:", error)
        }
    }
}

//
//  EditNoteView.swift
//  NoteApp
//
//  Created by Ricky Bryce on 2/12/26.
//

import SwiftUI

struct EditNoteView: View {
    let noteToEdit: Note?                
    @ObservedObject var viewModel: NoteViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var title: String = ""
    @State private var content: String = ""

    private var isNew: Bool { noteToEdit == nil }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {

            Text(isNew ? "New Note" : "Edit Note")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.top, 8)

            VStack(spacing: 0) {
                TextField("Title", text: $title)
                    .padding(14)

                Divider()

                TextEditor(text: $content)
                    .padding(10)
                    .frame(minHeight: 160)
            }
            .background(Color.white)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color(.systemGray5), lineWidth: 1)
            )

            Spacer()
        }
        .padding(.horizontal, 20)
        .background(Color(.systemGroupedBackground))
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Save") {
                    if let existing = noteToEdit {
                        viewModel.updateNote(existing, title: title, content: content)
                    } else {
                        viewModel.addNote(title: title, content: content)
                    }
                    dismiss()
                }
                .fontWeight(.semibold)
            }
        }
        .onAppear {
            if let n = noteToEdit {
                title = n.title
                content = n.content
            } else {
                title = ""
                content = ""
            }
        }
    }
}

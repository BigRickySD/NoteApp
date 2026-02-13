//
//  NoteDetailView.swift
//  NoteApp
//
//  Created by Ricky Bryce on 2/12/26.
//

import SwiftUI

struct NoteDetailView: View {
    let note: Note
    @ObservedObject var viewModel: NoteViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {

                Text("Note Details")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.top, 8)

                Text(note.title)
                    .font(.title)
                    .fontWeight(.bold)
                    .strikethrough(note.isCompleted)

                Text(note.content)
                    .font(.body)
                    .frame(maxWidth: .infinity, alignment: .leading)

                Spacer(minLength: 24)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 20)
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                NavigationLink {
                    EditNoteView(noteToEdit: note, viewModel: viewModel)
                } label: {
                    Image(systemName: "square.and.pencil")
                }
            }
        }
        .safeAreaInset(edge: .bottom) {
            Button {
                viewModel.toggleCompleted(note)
            } label: {
                Text(note.isCompleted ? "Mark as Incomplete" : "Mark as Completed")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
            }
            .background(note.isCompleted ? Color.orange : Color.green)
            .foregroundColor(.white)
            .cornerRadius(12)
            .padding(.horizontal, 20)
            .padding(.bottom, 12)
        }
    }
}

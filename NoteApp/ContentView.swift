//
//  ContentView.swift
//  NoteApp
//
//  Created by Ricky Bryce on 2/12/26.
//

import SwiftUI

struct ContentView: View {

    @StateObject private var viewModel = NoteViewModel()
    @State private var showAdd = false

    var body: some View {
        NavigationStack {
            List {
                if viewModel.notes.isEmpty {
                    VStack(spacing: 10) {
                        Text("No Notes Yet")
                            .font(.headline)
                        Text("Tap the pencil icon to add one.")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 30)
                    .listRowSeparator(.hidden)
                } else {
                    ForEach(viewModel.notes) { note in
                        NavigationLink {
                            NoteDetailView(note: note, viewModel: viewModel)
                        } label: {
                            HStack(spacing: 12) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(note.title.isEmpty ? "Untitled" : note.title)
                                        .font(.headline)
                                        .strikethrough(note.isCompleted)

                                    Text(note.content)
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                        .lineLimit(1)
                                }

                                Spacer()

                                if note.isCompleted {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(.green)
                                }
                            }
                            .padding(.vertical, 6)
                        }
                    }
                    .onDelete(perform: viewModel.deleteNotes)
                }
            }
            .listStyle(.plain)
            .navigationTitle("Notes")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showAdd = true
                    } label: {
                        Image(systemName: "square.and.pencil")
                    }
                }
            }
            .sheet(isPresented: $showAdd) {
                NavigationStack {
                    EditNoteView(noteToEdit: nil, viewModel: viewModel)
                }
            }
        }
    }
}



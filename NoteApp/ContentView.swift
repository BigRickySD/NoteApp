//
//  ContentView.swift
//  NoteApp
//
//  Created by Ricky Bryce on 2/12/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = NoteViewModel()
    @State private var showAddNote = false

    var body: some View {
        NavigationView {
            List {
                Section {
                    ForEach(viewModel.notes) { note in
                        ZStack {
                            NoteRow(note: note)

                            NavigationLink {
                                NoteDetailView(note: note, viewModel: viewModel)
                            } label: {
                                EmptyView()
                            }
                            .opacity(0)
                        }
                        .listRowInsets(EdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16))
                        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                            Button(role: .destructive) {
                                if let index = viewModel.notes.firstIndex(where: { $0.id == note.id }) {
                                    viewModel.deleteNotes(at: IndexSet(integer: index))
                                }
                            } label: {
                                Text("Delete")
                            }
                        }
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Notes")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showAddNote = true
                    } label: {
                        Image(systemName: "plus")
                            .foregroundColor(.blue)
                    }
                    .buttonStyle(.plain)   
                }
            }


            .sheet(isPresented: $showAddNote) {
                AddNoteView(viewModel: viewModel)
            }
        }
    }
}

private struct NoteRow: View {
    let note: Note

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(note.title)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .strikethrough(note.isCompleted)

                Text(note.content)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(1)
            }

            Spacer()

            if note.isCompleted {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.green)
            }

            Image(systemName: "chevron.right")
                .font(.subheadline)
                .foregroundColor(Color(.systemGray3))
        }
    }
}


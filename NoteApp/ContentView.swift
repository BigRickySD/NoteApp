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
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 14) {

                        Text("Notes")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .padding(.top, 8)

                        VStack(spacing: 10) {
                            ForEach(viewModel.notes) { note in
                                NavigationLink {
                                    NoteDetailView(note: note, viewModel: viewModel)
                                } label: {
                                    NoteRowCard(note: note)
                                }
                                .buttonStyle(.plain)
                            }
                            .onDelete(perform: viewModel.deleteNotes)
                        }

                        Spacer(minLength: 20)
                    }
                    .padding(.horizontal, 18)
                    .padding(.top, 10)
                }
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showAddNote = true
                    } label: {
                        Image(systemName: "plus")
                            .font(.title3)
                    }
                }
            }
            .sheet(isPresented: $showAddNote) {
                AddNoteView(viewModel: viewModel)
            }
        }
    }
}

struct NoteRowCard: View {
    let note: Note

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(note.title)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundColor(.primary)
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
        .padding(.vertical, 12)
        .padding(.horizontal, 14)
        .background(Color.white)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color(.systemGray5), lineWidth: 1)
        )
    }
}

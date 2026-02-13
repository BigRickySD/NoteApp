//
//  Note.swift
//  NoteApp
//
//  Created by Ricky Bryce on 2/12/26.
//

import Foundation

struct Note: Identifiable, Codable, Equatable {
    var id: UUID = UUID()
    var title: String
    var content: String
    var isCompleted: Bool = false
}

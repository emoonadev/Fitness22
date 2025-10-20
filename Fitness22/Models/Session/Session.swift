//
//  Session.swift
//  Fitness22
//
//  Created by Mickael Belhassen on 20/10/2025.
//

struct Session: Codable, Equatable {
    let length: Int
    let quoteAuthor: String
    let quote: String
    let chapterName: String
    let chapter: Int
    let difficulty: Difficulty
}

// MARK: - Enums

extension Session {
    
    enum Difficulty: String, Codable, CaseIterable {
        case easy = "Easy"
        case medium = "Medium" 
        case hard = "Hard"
    }
    
}

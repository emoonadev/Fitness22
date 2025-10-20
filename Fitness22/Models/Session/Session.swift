//
//  Session.swift
//  Fitness22
//
//  Created by Mickael Belhassen on 20/10/2025.
//

struct Session: Codable, Hashable {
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

        var imageName: String {
            switch self {
                case .easy: "intensity_1_dark"
                case .medium: "intensity_2_dark"
                case .hard: "intensity_1_dark"
            }
        }
    }
}

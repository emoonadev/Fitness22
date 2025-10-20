//
//  AlertItem.swift
//  Fitness22
//
//  Created by Mickael Belhassen on 20/10/2025.
//

import Foundation

struct AlertItem: Identifiable, Equatable {
    let id = UUID()
    let title: String
    let message: String
}

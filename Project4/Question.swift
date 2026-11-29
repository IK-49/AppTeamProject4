//
//  Questions.swift
//  Project4
//
//  Created by ikhokhar on 11/16/26.
//

import SwiftUI

struct Question: Codable, Identifiable {
    var id = UUID()
    let question: String
    let A: String
    let B: String
    let C: String
    let D: String
    let answer: String
    
    enum CodingKeys: String, CodingKey {
        case question, A, B, C, D, answer
    }
}

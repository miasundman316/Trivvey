//
//  Question.swift
//  Trivvey
//
//  Created by Mia Sundman on 3/29/26.
//
import SwiftUI

struct Question: Codable {
    let question: String
    let A: String
    let B: String
    let C: String
    let D: String
    let answer: String
}

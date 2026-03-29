//
//  ContentView.swift
//  Trivvey
//
//  Created by Mia Sundman on 3/29/26.
//

import SwiftUI

struct ContentView: View {
    @State private var questionBank: [Question] = []
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGray6)
                    .ignoresSafeArea()
                List(questionBank, id: \.question) { question in
                    NavigationLink {
                        QuestionView(question: question)
                    } label: {
                        Text(question.question)
                    }
                }
                .navigationTitle("Trivvey")
                .toolbar() {
                    ToolbarItem {
                        Button {
                            questionBank.shuffle()
                        } label: {
                            Image(systemName: "shuffle")
                        }
                    }
                }
                .padding()
            }
        }
        .onAppear {
            let url: URL = Bundle.main.url(forResource: "questions", withExtension: "json")!
            let data = try! Data(contentsOf: url)
            questionBank = try! JSONDecoder().decode([Question].self, from: data)
        }
    }
}

#Preview {
    ContentView()
}

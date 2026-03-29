//
//  QuestionView.swift
//  Trivvey
//
//  Created by Mia Sundman on 3/29/26.
//
import SwiftUI

struct QuestionView: View {
    let question: Question
    @State var response = " "
    
    var body: some View {
        VStack {
            Text(question.question)
                .font(.title)
                .frame(maxWidth: 350, minHeight: 150, alignment: .leading)
                .padding()
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .shadow(radius: 4)
            HStack {
                Spacer()
                Button {
                    response = (question.answer == "A") ? "Correct" : "Try Again!"
                } label: {
                    Text("A. \(question.A)")
                        .padding()
                        .frame(maxWidth: 150, minHeight: 80, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color(.systemBackground))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.blue, lineWidth: 2)
                                )
                            )
                }
                Text("    ")
                Button {
                    response = (question.answer == "B") ? "Correct" : "Try Again!"
                } label: {
                    Text("B. \(question.B)")
                        .padding()
                        .frame(maxWidth: 150, minHeight: 80, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color(.systemBackground))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.blue, lineWidth: 2)
                                )
                            )
                }
                Spacer()
            }
            .padding()
            HStack {
                Spacer()
                Button {
                    response = (question.answer == "C") ? "Correct" : "Try Again!"
                } label: {
                    Text("C. \(question.C)")
                        .padding()
                        .frame(maxWidth: 150, minHeight: 80, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color(.systemBackground))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.blue, lineWidth: 2)
                                )
                            )
                }
                Text("    ")
                Button {
                    response = (question.answer == "D") ? "Correct" : "Try Again!"
                } label: {
                    Text("D. \(question.D)")
                        .padding()
                        .frame(maxWidth: 150, minHeight: 80, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color(.systemBackground))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.blue, lineWidth: 2)
                                )
                            )
                }
                Spacer()
            }
            Text(response)
                .foregroundStyle(response == "Correct" ? Color.green : Color.red)
                .padding()
        }
    }
}

#Preview {
    ContentView()
}

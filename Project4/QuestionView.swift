//
//  QuestionView.swift
//  Project4
//
//  Created by ikhokhar on 11/15/26.
//

import SwiftUI
import Playgrounds

struct QuestionView: View {
    let question: Question
    @State private var result = ""
    
    var body: some View {
        VStack {
            Text(question.question).font(.title2).bold()        .multilineTextAlignment(.center)

            HStack{
                Button(question.A) {
                   check("A")
                }
                Button(question.B) {
                    check("B")
                }
            }
            HStack {
                Button(question.C) {
                    check("C")
                }
                Button(question.D) {
                    check("D")
                }
            }
            Text(result)
        }.buttonStyle(.borderedProminent).padding()
    }
    
    func check(_ letter: String) {
            result = (letter == question.answer) ? "Correct!" : "Wrong!"
    }
}



#Preview {
    let question1 = Question(
        question: "A flashing red traffic light signifies that a driver should do what?",
        A: "stop",
        B: "speed up",
        C: "proceed with caution",
        D: "honk the horn",
        answer: "A"
      )
    QuestionView(question: question1)
}

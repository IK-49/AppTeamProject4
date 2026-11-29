import SwiftUI
import Playgrounds

struct ContentView: View {
    // store questions
    @State private var questions: [Question] = []
    
    var body: some View {
        ZStack() {
            NavigationStack {
                List {
                    ForEach(questions) { question in
                        NavigationLink {
                            QuestionView(question: question)
                        } label: {
                            Text(question.question)
                        }.buttonStyle(.borderedProminent)
                    }
                    
                }.navigationTitle("Trivvey").toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            shuffle()
                        } label: {
                            Label("Shuffle", systemImage: "shuffle")
                        }
                        .labelStyle(.iconOnly)
                        .font(.title2).padding()
                    }
                }
                
                // Add shuffle button in toolbar
                
                
            }
            .onAppear {
                let url: URL = Bundle.main.url(forResource: "questions", withExtension: "json")!
                let data = try! Data(contentsOf: url)
                // decode the questions
                let decoder = JSONDecoder()
                questions = try! decoder.decode([Question].self, from: data)
            }
        }
    }
    
    func shuffle() {
        questions.shuffle()
    }
}

#Preview {
    ContentView()
}

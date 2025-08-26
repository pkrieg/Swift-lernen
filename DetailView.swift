//
//  DetailView.swift
//  Swift lernen
//
//  Created by Peter on 08.08.25.
//

import SwiftUI

struct DetailView: View {
    
    let topic: Topic
    
    var body: some View {
        
        ScrollView{
            VStack(alignment: .leading, spacing: 12) {
                Text(topic.title).font(.title).bold().foregroundColor(.blue)
                Text(topic.explanation)
                Text("Code-Beispiel")
                    .font(.title).bold()
                Text(topic.codeSnippet)
                    .font(.system(size: 14,
                                  design:.monospaced))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color.gray.opacity(0.4))
                    .clipShape(RoundedRectangle(cornerRadius: 8)
                    )
            }
            .padding()
        }
        
    }
}

#Preview {
    DetailView(
        topic: Topic(
            title: "Kostante",
            explanation: "Speichert Daten",
            codeSnippet: "Let variable: String"
        )
    )
}

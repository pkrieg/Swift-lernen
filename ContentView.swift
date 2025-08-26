//
//  ContentView.swift
//  Swift lernen
//
//  Created by Peter on 08.08.25.
//

import SwiftUI

struct ContentView: View {
    
    @ObservedObject var viewModel = ViewModel()
    
    var body: some View {
        
        NavigationStack {
            
            List {
                ForEach(viewModel.topics, id: \.self) { 
                    topic in
                    NavigationLink(topic.title) {
                        DetailView(topic: topic)
                    }
                }
                
            }
            .navigationTitle("Swift Lernen")
            .navigationBarTitleDisplayMode(.inline)
            
        }
        
    }
}
    
#Preview {
    ContentView()
}

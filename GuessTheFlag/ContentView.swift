//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by Kasper Veliz on 2/4/26.
//

import SwiftUI

struct ContentView: View {
    
    var countries = ["Estonia", "France", "Germany", "Ireland", "Italy", "Nigeria", "Poland", "Spain", "UK", "Ukraine", "USA"]
    
    var correctAns = Int.random(in: 0..<2)
    
    var body: some View {
        VStack (spacing: 30){
            VStack{
                Text("Tap the flag of")
                Text(countries[correctAns])
            }
            ForEach(0..<3){ i in
                Button(){
                    //Flag tapped
                } label: {
                    Image(countries[i])
                }
            }
        }
    }
}

#Preview {
    ContentView()
}

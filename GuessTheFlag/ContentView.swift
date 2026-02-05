//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by Kasper Veliz on 2/4/26.
//

import SwiftUI

struct ContentView: View {
    
    @State var countries = ["Estonia", "France", "Germany", "Ireland", "Italy", "Nigeria", "Poland", "Spain", "UK", "Ukraine", "US"].shuffled()
    
    @State var correctAns = Int.random(in: 0..<2)
    
    @State private var showingScore = false
    @State private var scoreTitle = ""
    @State private var score = 0
    @State private var highScore = 0
    
    var body: some View {
        ZStack{
            Color.gray.ignoresSafeArea()
            
            VStack(spacing: 30){
                VStack{
                    Spacer()
                    Text("High Score: \(highScore)")
                        .foregroundColor(.white)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    Spacer()
                    Text("Tap the flag of")
                        .foregroundColor(.white)
                        .font(.title)
                    Text(countries[correctAns])
                        .foregroundColor(.white)
                        .font(.title2)
                        .fontWeight(.bold)

                }
                ForEach(0..<3){ i in
                    Button(){
                        flagTapped(number: i)
                    } label: {
                        Image(countries[i])
                    }
                }
                Spacer()
                Spacer()
            }
        }
        .alert(scoreTitle, isPresented: $showingScore){
            Button("Continue", action: askQuestion)
        }message: {
            Text("Your score is \(score)")
        }
    }
    
    func askQuestion(){
        countries.shuffle()
        correctAns = Int.random(in: 0..<2)
    }
    
    func flagTapped(number: Int){
        if number == correctAns{
            scoreTitle = "Correct!"
            score += 1
            if (score > highScore){
                highScore = score
            }
        }
        else{
            scoreTitle = "Wrong!"
            if (score > 0){
                score = 0
            }
        }
        
        showingScore = true
    }
}

#Preview {
    ContentView()
}

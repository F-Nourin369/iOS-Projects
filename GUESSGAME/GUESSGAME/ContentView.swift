//
//  ContentView.swift
//  GUESSGAME
//
//  Created by Fathima Nourin on 17/06/25.
//

import SwiftUI

struct ContentView: View {
    @State var score=0;
    @State var correctAnswer=0;
    @State var gameTitle="?";
    @State var gameTitleColor: Color = .black
    @State var gameSubTitle="";
    var body: some View {
        VStack {
            Text(gameTitle)
                .font(.system(size: 40, weight: .semibold,))
                .font(.largeTitle)
                .foregroundColor(gameTitleColor)
            Text(gameSubTitle)
            
            Spacer()
            Text("Score \(score)")
                .font(.system(size: 20, weight: .semibold,))
            Spacer()
            Button(action:{checkAnswer(answer:0)}
                   ,label:{Image("cat")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(maxWidth: .infinity)
                    .frame(height:50)
                    .background(Color.purple)
                    .clipShape(RoundedRectangle(cornerRadius: 6))
                    .shadow(radius: 2)
            })
            Button(action:{checkAnswer(answer:1)}
                   ,label:{Image("dog")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(maxWidth: .infinity)
                    .frame(height:50)
                    .background(Color.purple)
                    .clipShape(RoundedRectangle(cornerRadius: 6))
            })
            Button(action:{checkAnswer(answer:2)}
                   ,label:{Image("fox")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(maxWidth: .infinity)
                    .frame(height:50)
                    .background(Color.purple)
                    .clipShape(RoundedRectangle(cornerRadius: 6))
            })
            Spacer()
        }
        .padding()
    }
    func checkAnswer(answer: Int){
        if(correctAnswer==answer)
        {
            gameTitle="Success!"
            gameTitleColor = .green
            score+=1
        }
        else{
            gameTitle="Fail!"
            gameTitleColor = .red
               
            if score != 0
            {
                score-=1
            }
        }
        if(correctAnswer==0)
        {
            gameSubTitle="Correct answer is Cat"
        }
        if(correctAnswer==1)
        {
            gameSubTitle="Correct answer is Dog"
        }
        if(correctAnswer==2)
        {
            gameSubTitle="Correct answer is Fox"
        }
        findRandomCorrectAnswer()
    }
    
    func findRandomCorrectAnswer(){
        let randomCorrectAnswer=Int.random(in: 0..<3)
        correctAnswer=randomCorrectAnswer
    }
}

#Preview {
    ContentView()
}

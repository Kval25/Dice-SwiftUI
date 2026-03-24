//
//  ContentView.swift
//  Dice-SwiftUI
//
//  Created by REAL  on 24/03/26.
//

import SwiftUI

struct ContentView: View {
    @State var leftdiceNumber = 1
   @State var rightdiceNumber = 1
    var body: some View {
        ZStack{
            Image("background")
                .resizable()
                .ignoresSafeArea()
            VStack() {
                Image("diceeLogo")
                Spacer()
                
                HStack(spacing: 50){
                    DiceView(n: leftdiceNumber)
                    DiceView(n: rightdiceNumber)
                }
                .padding(.horizontal)
                Spacer()
                Button(action: {
                    self.leftdiceNumber = Int.random(in: 1...6)
                    self.rightdiceNumber = Int.random(in: 1...6)
                    
                }){
                    Text("Roll").font(.system(size: 40))
                        .fontWeight(.heavy)
                        .foregroundColor(.white)
                        .padding(.horizontal)
                }
                .background(Color.red)
            }
        }
    }
}

struct DiceView : View {
    let n: Int
    var body: some View {
        Image("dice\(n)")
            .resizable()
            .aspectRatio(1,contentMode: .fit)
            .padding()
        
    }
}

#Preview {
    ContentView()
}

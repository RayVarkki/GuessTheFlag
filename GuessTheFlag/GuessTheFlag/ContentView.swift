//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by Ray Varkki on 2025-04-08.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            HStack {
                Text("1")
                Text("2")
                Text("3")
            }
            HStack {
                Text("4")
                Text("5")
                Text("6")
            }
            HStack {
                Text("7")
                Text("8")
                Text("9")
            }
        }.background(Color.red)
            .padding()
        ZStack {
            VStack(spacing : 0) {
                Color.red
                Color.blue
            }
            
            Text("Hey homie, I'm Tony(LC SIGN)")
                .foregroundStyle(.secondary)
                .padding(50)
                .background(.ultraThinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 10))
        }
        .ignoresSafeArea()
        
        LinearGradient(colors: [.yellow, .blue], startPoint: .top, endPoint: .bottom)
        
        LinearGradient(stops: [.init(color: Color.orange, location: 0.15),
                               .init(color: Color.green, location: 0.75),
                               .init(color: Color.yellow, location: 1)
        ], startPoint: .leading, endPoint: .trailing)
        
        Text("Welcome to why did you redeem it")
            .font(.caption.monospaced())
            .mask {
                Text("████████████████████████████████")
                    .font(.caption.monospaced())
                    .foregroundStyle(.black)
            }
            .background(Color.red)
        
        Text("WHY DID YOU REDEEM IT??")
            .frame(width: 100, height: 100)
            .background(.red.gradient)

        
    }
}

#Preview {
    ContentView()
}

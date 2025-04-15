//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by Ray Varkki on 2025-04-08.
//

import SwiftUI

struct ContentView: View {
    
    @State private var showAlert = false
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
        
        VStack {
            Button("Button 1") { }
                .buttonStyle(.bordered)
            Button("Button 2", role: .destructive) { }
                .buttonStyle(.bordered)
                .tint(.green)
            Button("Button 3") { }
                .buttonStyle(.borderedProminent)
            Button("Button 4", role: .destructive) { }
                .buttonStyle(.borderedProminent)
            Button {
                print("Button was tapped")
            } label: {
                Text("Tap me!")
                    .padding()
                    .foregroundStyle(.white)
                    .background(.red)
            }
            Button("Hi") {
                
            }
            Button("Edit", systemImage: "pencil") {
                print("Edit button was tapped")
            }
            Button {
                print("Edit button was tapped")
            } label: {
                Label("Edit", systemImage: "pencil")
                    .padding()
                    .foregroundStyle(.white)
                    .background(.red)
            }
            Button("Show Alert"){
                showAlert = true
            }.alert("YOU REDEEMED IT!!", isPresented: $showAlert) {
                Button("OK sorry SAR...", role: .cancel){
                    
                }
            } message: {
                Text("Next time don't redeem it")
            }
        }

    }
}

#Preview {
    ContentView()
}

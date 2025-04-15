//
//  ContentView.swift
//  WeSplit
//
//  Created by Ray Varkki on 2025-04-01.
//

import SwiftUI

struct ContentView: View {
    
    @State private var checkAmount = 0.0
    @State private var numberOfPeople = 0
    @State private var tipPercentage = 15
    let tipPercentages = [10, 15, 20, 0, 5]
    var totalPerPerson : Double {
        
        let peopleCount = Double(numberOfPeople + 2)
        let totalAmount = checkAmount * Double(tipPercentage) / Double(100) + checkAmount
        return (totalAmount / peopleCount)
    }
    @FocusState private var amountIsFocused : Bool
    
    var body: some View {
        NavigationStack{
            Form {
                
                Section("Subtotal before tip") {
                    TextField("Amount", value: $checkAmount, format: .currency(code: Locale.current.currency?.identifier ?? "USD")).keyboardType(.decimalPad).focused($amountIsFocused)
                }
                Picker("Number of People", selection: $numberOfPeople) {
                    ForEach(2..<100){
                        Text("\($0) people")
                    }
                }
                Section {
                    
                    VStack {
                        Text("How much tip do you want to leave?").font(.callout) + Text("\n 0 is OK")
                            .font(.headline)
                        Picker("Tip Percentage", selection: $tipPercentage, content: {
                            ForEach(0..<101, id: \.self) {
                                Text($0, format: .percent)
                            }
                        }).pickerStyle(.navigationLink)
                    }
                }
                
                Section("Amount per person") {
                    HStack {
                        Text("Total per person :")
                        Spacer()
                        Text(totalPerPerson, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                    }
                }
                Section{
                    HStack{
                        Text("Total Cheque")
                        Spacer()
                        Text((totalPerPerson * Double(numberOfPeople + 2)), format : .currency(code : Locale.current.currency?.identifier ?? "USD"))
                    }
                }
            }.navigationTitle("YouSplit")
                .toolbar {
                    if amountIsFocused {
                        Button("Done"){
                            amountIsFocused = false
                        }
                    }
                }
        }
    }
}

#Preview {
    ContentView()
}
//Have a way to display to the user how much each person has to pay. Like a focused view
//Move total Cheque to the bottom of the view
//Fix padding on the tip section
//Improve Amount per person label padding
//Improve sentence case structure. Keep it consistent.



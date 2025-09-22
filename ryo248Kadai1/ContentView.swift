//
//  ContentView.swift
//  ryo248Kadai1
//
//  Created by Ryo Nishi on 2025/09/10.
//

import SwiftUI

struct ContentView: View {
    @State private var num1: String = ""
    @State private var num2: String = ""
    @State private var num3: String = ""
    @State private var num4: String = ""
    @State private var num5: String = ""
    
    @State private var resultNum: Int? = nil
    

    var body: some View {
        VStack {
            TextField("", text: $num1)
                .textFieldStyle(.roundedBorder)
                .padding()
            TextField("", text: $num2)
                .textFieldStyle(.roundedBorder)
                .padding()
            TextField("", text: $num3)
                .textFieldStyle(.roundedBorder)
                .padding()
            TextField("", text: $num4)
                .textFieldStyle(.roundedBorder)
                .padding()
            TextField("", text: $num5)
                .textFieldStyle(.roundedBorder)
                .padding()

            
            Button("Button") {
                let n1 = Int(num1) ?? 0
                let n2 = Int(num2) ?? 0
                let n3 = Int(num3) ?? 0
                let n4 = Int(num4) ?? 0
                let n5 = Int(num5) ?? 0
                resultNum = n1 + n2 + n3 + n4 + n5
            }
            
            if let resultNum {
                Text("\(resultNum)")
                    .font(.title)
                    .bold()
                    .padding()
            }
            
        }
    }
}


#Preview {
    ContentView()
}

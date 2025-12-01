//
//  ContentView.swift
//  FirstApp
//
//  Created by Surya Pratap on 01/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
    
        VStack{
            Text("Swift Coding Club")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.red)
            Button(action: {
                
            }) {
                Text("Button")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding(8)
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
                    .cornerRadius(10)
                
            }
        }
        .padding(50)
        
        }
        
    }

#Preview {
    ContentView()
}

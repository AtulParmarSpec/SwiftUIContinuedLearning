//
//  ScrollViewReaderBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 10/04/25.
//

import SwiftUI

struct ScrollViewReaderBootcamp: View {
    
    @State var textFieldValue: String = ""
    @State var scrollToIndex: Int = 0
    
    var body: some View {
        VStack {
            
            TextField("Enter a # here", text: $textFieldValue)
                .frame(maxWidth: .infinity)
                .frame(height: 55)
                .border(Color.gray)
                .keyboardType(.numberPad)
                .background(Color.gray.opacity(0.2))
                .cornerRadius(10)
                .padding(20)
        
            
            Button("Click me to go to #") {
                if let index = Int(textFieldValue) {
                    scrollToIndex = index
                }
            }
            
            ScrollView {
                ScrollViewReader { proxy in
                    
                    ForEach(0..<50) { index in
                        Text("Item #\((index).description)")
                            .font(.headline)
                            .frame(height: 200)
                            .frame(maxWidth: .infinity)
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(radius: 10)
                            .padding()
                            .id(index)
                    }
                    .onChange(of: scrollToIndex) { oldValue, newValue in
                        withAnimation(.spring) {
                            proxy.scrollTo(newValue, anchor: .top)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    ScrollViewReaderBootcamp()
}

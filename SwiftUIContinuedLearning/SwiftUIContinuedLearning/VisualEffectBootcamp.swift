//
//  VisualEffectBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 15/05/25.
//

import SwiftUI

struct VisualEffectBootcamp: View {
    
    @State private var showSpacer: Bool = false
    
    var body: some View {
        
        /*
        VStack {
            Text("Hello, World gdfgdfgdf !")
                .padding()
                .background(Color.red)
                .visualEffect { content, geometry in
                    content
                    //.grayscale(geometry.size.width >= 200 ? 1 : 0)
                        .grayscale(geometry.frame(in: .global).minY < 300 ? 1 : 0)
                }
            if showSpacer {
                Spacer()
            }
        }
        .animation(.easeIn, value: showSpacer)
        .onTapGesture {
            showSpacer.toggle()
        }
        */
          
        
        
        /*
        GeometryReader { geometry in
            Text("\(geometry.size.width) x \(geometry.size.height)")
                .padding()
                .background(Color.red)
                .grayscale(0)
        }
        .background(Color.blue)
//        .frame(width: 100)
        .padding()
        */
        
        ScrollView {
            VStack (spacing: 30){
                ForEach(0..<100) { index in
                    Rectangle()
                        .frame(width: 300, height: 200)
                        .frame(maxWidth: .infinity)
                        .background(.orange)
                        .visualEffect { content, geometry in
                            content
                                .offset(x: geometry.frame(in: .global).minY * 0.5)
                        }
                }
            }
        }
        
    }
}

#Preview {
    VisualEffectBootcamp()
}

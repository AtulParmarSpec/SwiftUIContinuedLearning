//
//  MagnificationGestureBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 09/04/25.
//

import SwiftUI

struct MagnificationGestureBootcamp: View {
    
    @State var currentAmount: CGFloat = 0
    @State var lastAmmount: CGFloat = 0
    
    var body: some View {
        
        VStack {
            HStack {
                Circle().frame(width: 35, height: 35)
                Text("Hello World!")
                Spacer()
                Image(systemName: "ellipsis")
            }
            .padding(.horizontal)
            Rectangle()
                .frame(height: 300)
                .scaleEffect(1 + currentAmount)
                .gesture(
                    MagnificationGesture()
                        .onChanged { value in
                            currentAmount = value - 1
                        }
                        .onEnded { value in
                            withAnimation(.spring) {
                                currentAmount = 0
                            }
                        }
                )
            HStack {
                Image(systemName: "heart.fill")
                Image(systemName: "text.bubble.fill")
                Spacer()
            }
            .padding(.horizontal)
            .font(.headline)
            Text("This is the caption of my photo")
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
        }
        
        /*
        Text("Hello World!")
            .font(.title)
            .padding(40)
            .background(Color.red.cornerRadius(10))
            .scaleEffect(1 + currentAmount + lastAmmount)
            .gesture(
                MagnificationGesture()
                    .onChanged { scale in
                        currentAmount = scale - 1
                    }
                    .onEnded { scale in
                        lastAmmount += currentAmount
                        currentAmount = 0
                    }
            )*/
    }
}

#Preview {
    MagnificationGestureBootcamp()
}

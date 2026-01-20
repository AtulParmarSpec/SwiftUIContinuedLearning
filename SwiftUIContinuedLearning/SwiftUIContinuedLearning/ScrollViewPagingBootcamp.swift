//
//  ScrollViewPagingBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 16/05/25.
//

import SwiftUI

struct ScrollViewPagingBootcamp: View {
    
    @State private var scrollPosition: Int? = nil
    
    var body: some View {
        /*
        ScrollView {
            VStack (spacing:0){
                ForEach(0..<20) { index in
                    Rectangle()
                        .ignoresSafeArea(.all)
                        //.frame(width: 300, height: 300)
                        .overlay(content: {
                            Text("\(index)")
                                .foregroundStyle(.white)
                        })
                        .frame(maxWidth: .infinity)
                        //.padding(.vertical, 10)
                        .containerRelativeFrame(.vertical, alignment: .center)
                }
            }
        }
        .ignoresSafeArea(.all)
        .scrollBounceBehavior(.basedOnSize)
        .scrollTargetLayout()
        .scrollTargetBehavior(.paging)
        */
        
        VStack {
            
            Button("Scroll to") {
                //Assign random number between 0 to 19
                scrollPosition = (0..<20).randomElement()
            }
            
            ScrollView (.horizontal){
                HStack (spacing:0){
                    ForEach(0..<20) { index in
                        Rectangle()
                            .frame(width: 300, height: 300)
                            .cornerRadius(10)
                            .overlay(content: {
                                Text("\(index)")
                                    .foregroundStyle(.white)
                            })
                            .frame(maxWidth: .infinity)
                            .padding(10)
                            .id(index)
                            .scrollTransition (.interactive.threshold(.visible(0.9))) { content, phase in
                                content
                                    .opacity(phase.isIdentity ? 1 : 0)
                                    .offset(y: phase.isIdentity ? 0 : -100)
                            }
                        //.containerRelativeFrame(.horizontal, alignment: .center)
                    }
                }
            }
            .ignoresSafeArea(.all)
            .scrollBounceBehavior(.basedOnSize)
            .scrollTargetLayout()
            //.scrollTargetBehavior(.paging)
            .scrollTargetBehavior(.viewAligned)
            .scrollPosition(id: $scrollPosition, anchor: .center)
            .animation(.smooth, value: scrollPosition)
        }
    }
}

#Preview {
    ScrollViewPagingBootcamp()
}

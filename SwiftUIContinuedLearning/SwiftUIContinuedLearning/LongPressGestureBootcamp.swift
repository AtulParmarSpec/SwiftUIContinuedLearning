//
//  LongPressGestureBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 09/04/25.
//

import SwiftUI

struct LongPressGestureBootcamp: View {
    
    @State var isComplete: Bool = false
    @State var isSuccess: Bool = false
    
    var body: some View {
        
        
        VStack {
            Rectangle()
                .fill(isSuccess ? .green : .blue)
                .frame(maxWidth: isComplete ? .infinity : 0)
                .frame(height: 55)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.yellow)
            
            HStack {
                Text("Click here to long press")
                    .foregroundStyle(.white)
                    .padding()
                    .background(.black)
                    .cornerRadius(10)
                    .onLongPressGesture(minimumDuration: 1.0, maximumDistance: 50, pressing: { isPressing in
                        // Start of press -> Min duration
                        if isPressing {
                            withAnimation(.easeInOut(duration: 1.0)) {
                                isComplete = true
                            }
                        } else {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                                if !isSuccess {
                                    withAnimation(.easeInOut) {
                                        isComplete = false
                                    }
                                }
                            }
                        }
                    },  perform: {
                        // at the min duration
                        withAnimation(.easeInOut) {
                            isSuccess = true
                        }
                        
                    })
                
                Text("Reset")
                    .foregroundStyle(.white)
                    .padding()
                    .background(.black)
                    .cornerRadius(10)
                    .onTapGesture {
                        isComplete = false
                        isSuccess = false
                    }
            }
                
        }
        
        
        /*
        Text(isComplete ? "Completed" : "Long Press Me")
            .padding()
            .padding(.horizontal)
            .background(isComplete ? .green : .gray)
            .cornerRadius(10)
//            .onTapGesture {
//                isComplete.toggle()
//            }
//            .onLongPressGesture {
//                isComplete.toggle()
//            }
            .onLongPressGesture(minimumDuration: 5.0, maximumDistance: 50, perform: {
                isComplete.toggle()
            })*/
    }
}

#Preview {
    LongPressGestureBootcamp()
}

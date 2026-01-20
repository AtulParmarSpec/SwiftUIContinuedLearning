//
//  AlignmentGuidesBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 15/05/25.
//

import SwiftUI

//https://swiftui-lab.com/alignment-guides/

struct AlignmentGuidesBootcamp: View {
    var body: some View {
        VStack (alignment: .leading) {
            Text("Hello, World!")
                .background(Color.red)
                //.padding(.leading)
                //.offset(x: 20)
                .alignmentGuide(.leading) { dimension in
                    //return 20
                    return dimension.width
                }
            
            Text("This is some other text")
                .background(Color.blue)
        }
        .background(Color.green)
    }
}

struct AlignmentChildView: View {
    var body: some View {
        VStack (alignment: .leading, spacing: 20) {
            row(title: "Row 1")
            row(title: "Row 2", showIcon: true)
            row(title: "Row 3")
        }
        .padding()
        .background(Color.white)
        .cornerRadius(10)
        .shadow(radius: 10)
        .padding(40)
    }
    
    private func row(title: String, showIcon: Bool = false) -> some View {
        HStack(spacing: 10) {
            if showIcon {
                Image(systemName: "info.circle")
                    .frame(width: 30, height: 30)
                    //.opacity(showIcon ? 1 : 0)
            }
            
            Text(title)
            
            Spacer()
        }
        .background(.red)
        .alignmentGuide(.leading) { dimension in
            return showIcon ? 40 : 0
        }
    }
}

#Preview {
    AlignmentChildView()
}

//
//  HashableBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 16/04/25.
//

import SwiftUI

struct MyCustomModel: Hashable {
    var title: String
    
    //Optional
//    func hash(into hasher: inout Hasher) {
//        hasher.combine(title)
//    }
}

struct HashableBootcamp: View {
    
    let data:[MyCustomModel] = [
        MyCustomModel(title: "One"),
        MyCustomModel(title: "Two"),
        MyCustomModel(title: "Three"),
        MyCustomModel(title: "Four"),
        MyCustomModel(title: "Five")
    ]
    
    var body: some View {
        ScrollView {
            VStack (spacing: 40){
                ForEach(data, id: \.self) { item in
                    Text(item.hashValue.description)
                        .font(.headline)
                }
            }
        }
    }
}

#Preview {
    HashableBootcamp()
}

//
//  AccessibilityTextBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 15/05/25.
//

import SwiftUI

struct AccessibilityTextBootcamp: View {
    
    @Environment(\.sizeCategory) var sizeCategory
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(0..<10) { _ in
                    VStack (alignment: .leading, spacing: 8, content: {
                        HStack {
                            Image(systemName: "heart.fill")
                            Text("Hello, World!")
                                .truncationMode(.tail)
                        }
                        .font(.title)
                        
                        Text("This is the some longer text expands to multiple lines.")
                            .font(.subheadline)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .lineLimit(3)
                            .minimumScaleFactor(sizeCategory.customMinScaleFactor)
                    })
                    //.frame(height: 100)
                    .background(Color.yellow)
                    
                }
            }
            .listStyle(PlainListStyle())
            .navigationTitle("Hello, World!")
        }
    }
}

extension ContentSizeCategory {
    var customMinScaleFactor: CGFloat {
        switch self {
        case .extraSmall, .small, .medium:
            return 1.0
        case .large, .extraLarge, .extraExtraLarge:
            return 0.7
        default:
            return 0.8
        }
    }
}

#Preview {
    AccessibilityTextBootcamp()
}

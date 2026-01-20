//
//  AccessibilityVoiceOverBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 15/05/25.
//

import SwiftUI

struct AccessibilityVoiceOverBootcamp: View {
    
    @State private var isActive: Bool = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("PREFERENCES")) {
                    Toggle("Volume", isOn: $isActive)
                    
                    HStack {
                        Text("Volume: ")
                        Spacer()
                        Text(isActive ? "TRUE" : "FALSE")
                            .accessibilityHidden(true)
                    }
                    .background(Color.black.opacity(0.001))
                    .onTapGesture {
                        isActive.toggle()
                    }
                    .accessibilityElement(children: .combine)
                    .accessibilityAddTraits(.isButton)
                    .accessibilityValue(Text(isActive ? "is on" : "is off"))
                    .accessibilityHint("Double tap to toggle volume setting")
                    .accessibilityAction {
                        isActive.toggle()
                    }
                }
                
                Section(header: Text("APPLICATION")) {
                    Button("Favorites") {}
                        .accessibilityRemoveTraits(.isButton)
                    
                    Button {
                        
                    } label: {
                        Image(systemName: "heart.fill")
                    }
                    .accessibilityLabel("Favorites")

                    Text("Favorites")
                        .accessibilityAddTraits(.isButton)
                        .onTapGesture {
                            
                        }
                }
                
                VStack {
                    Text("CONTENT")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(.secondary)
                        .font(.caption)
                        .accessibilityAddTraits(.isHeader)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(0..<10) { index in
                                VStack {
                                    Image("DummyImage")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 100, height: 100)
                                        .cornerRadius(10)
                                    Text("Image \(index)")
                                        .font(.caption)
                                }
                                .onTapGesture {
                                    
                                }
                                .accessibilityElement(children: .combine)
                                .accessibilityAddTraits(.isButton)
                                .accessibilityLabel("Item \(index). image of user")
                                .accessibilityHint("Double tap to open.")
                                .accessibilityAction {
                                    
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle(Text("Settings"))
        }
    }
}

#Preview {
    AccessibilityVoiceOverBootcamp()
}

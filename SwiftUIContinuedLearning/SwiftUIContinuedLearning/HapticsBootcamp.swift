//
//  HapticsBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 15/04/25.
//

import SwiftUI

class HapticManager {
    static let instance = HapticManager()
    
    private init() {}
    
    func impact(style: UIImpactFeedbackGenerator.FeedbackStyle) {
        let generator = UIImpactFeedbackGenerator(style: style)
        generator.impactOccurred()
        //UIImpactFeedbackGenerator(style: style).impactOccurred()
    }
    
    func notification(type: UINotificationFeedbackGenerator.FeedbackType) {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(type)
    }
}

struct HapticsBootcamp: View {
    var body: some View {
        VStack (spacing: 20) {
            Button("notification success") { HapticManager.instance.notification(type: .success) }
            Button("notification warning") { HapticManager.instance.notification(type: .warning) }
            Button("notification error") { HapticManager.instance.notification(type: .error) }
            
            Divider()
            
            Button("impact soft") { HapticManager.instance.impact(style: .soft) }
            Button("impact rigid") { HapticManager.instance.impact(style: .rigid) }
            Button("impact medium") { HapticManager.instance.impact(style: .medium) }
            Button("impact light") { HapticManager.instance.impact(style: .light) }
            Button("impact heavy") { HapticManager.instance.impact(style: .heavy) }
            
        }
    }
}

#Preview {
    HapticsBootcamp()
}

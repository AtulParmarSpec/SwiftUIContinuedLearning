//
//  TimerBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 08/05/25.
//

import SwiftUI

struct TimerBootcamp: View {
    
    let timer = Timer.publish(every: 1, on: .main, in: .common)
        .autoconnect()
    
    let timer2 = Timer.publish(every: 0.5, on: .main, in: .common)
        .autoconnect()
    
    let timer3 = Timer.publish(every: 3.0, on: .main, in: .common)
        .autoconnect()
    
    // Current Time
    @State var currentDate: Date = Date()
    var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.timeStyle = .medium
        return formatter
    }
    
    //Countdown
    @State var count: Int = 10
    @State var finishedText: String? = nil
    
    //Countdown to date
    @State var timeRemaining: String = ""
    let futureDate: Date = Calendar.current.date(byAdding: .hour, value: 1, to: Date()) ?? Date()
    
    func updateTimeRemaining() {
        let remaining = Calendar.current.dateComponents([.hour, .minute, .second], from: Date(), to: futureDate)
        
        let hours = remaining.hour ?? 0
        let minutes = remaining.minute ?? 0
        let seconds = remaining.second ?? 0
        
        timeRemaining = String(format: "%02d:%02d:%02d", hours, minutes, seconds)

    }
    
    //Animation counter
    @State var counter: Int = 0
    
    //Animation counter
    @State var tabCount: Int = 0
    
    var body: some View {
        ZStack {
            RadialGradient(
                gradient: Gradient(colors: [Color(#colorLiteral(red: 0.3647058904, green: 0.06666667014, blue: 0.9686274529, alpha: 1)), Color(#colorLiteral(red: 0.09019608051, green: 0, blue: 0.3019607961, alpha: 1))]),
                center: .center,
                startRadius: 5,
                endRadius: 500)
            .ignoresSafeArea(edges: .all)
            
            /*
            VStack {
                Text(dateFormatter.string(from: currentDate))
                    .font(.system(size: 100, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.1)
                
                Text(finishedText ?? "\(count)")
                    .font(.system(size: 100, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.1)
                
                Text(timeRemaining)
                    .font(.system(size: 100, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.1)
                
                HStack {
                    Circle()
                        .offset(y: counter == 1 ? -20 : 0)
                    Circle()
                        .offset(y: counter == 2 ? -20 : 0)
                    Circle()
                        .offset(y: counter == 3 ? -20 : 0)
                }
                .frame(width: 200)
                .foregroundStyle(.white)
                
                
                
            }*/
            
            TabView(selection: $tabCount) {
                Rectangle()
                    .foregroundStyle(.red)
                    .tag(1)
                Rectangle()
                    .foregroundStyle(.blue)
                    .tag(2)
                Rectangle()
                    .foregroundStyle(.green)
                    .tag(3)
                Rectangle()
                    .foregroundStyle(.orange)
                    .tag(4)
                Rectangle()
                    .foregroundStyle(.pink)
                    .tag(5)
            }
            .frame(height: 200)
            .tabViewStyle(PageTabViewStyle())
                
        }
//        .onReceive(timer) { value in
//            currentDate = value
//            
//            if count < 1 {
//                finishedText = "Time's Up!"
//            } else {
//                count -= 1
//            }
//            
//            updateTimeRemaining()
//        }
//        .onReceive(timer2) { value in
//            withAnimation(.easeInOut(duration: 0.5)) {
//                counter = counter == 3 ? 0 : counter + 1
//            }
//        }
        .onReceive(timer3) { value in
            withAnimation(.default) {
                tabCount = tabCount == 5 ? 1 : tabCount + 1
            }
        }
    }
}

#Preview {
    TimerBootcamp()
}

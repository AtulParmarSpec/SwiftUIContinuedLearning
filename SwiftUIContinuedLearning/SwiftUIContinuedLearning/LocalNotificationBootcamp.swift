//
//  LocalNotificationBootcamp.swift
//  SwiftUIContinuedLearning
//
//  Created by Atul Parmar on 15/04/25.
//

import SwiftUI
import UserNotifications
import CoreLocation

class NotificationManager {
    static let instance = NotificationManager()
    
    func requestAuthorization() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { success, error in
            if let error = error {
                print("Error requesting authorization: \(error)")
            } else {
                print(success ? "Authorization granted" : "Authorization denied")
            }
        }
    }
    
    func scheduleNotification() {
        let content = UNMutableNotificationContent()
        content.title = "This is first local notification"
        content.body = "This was so easy...!"
        content.sound = .default
        content.badge = 1
        
        // Time
        //let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 5.0, repeats: false)
        
        // Calender
        /*
        var dateComponents = DateComponents()
        dateComponents.hour = 15
        dateComponents.minute = 24
        dateComponents.weekday = 3 //Sunday = 1, Monday = 2 .... Saturday = 7
        
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        */
        
        // Location
        let region = CLCircularRegion(
            center: CLLocationCoordinate2D(latitude: 40.00, longitude: 50.00),
            radius: 100,
            identifier: UUID().uuidString)
        region.notifyOnEntry = true
        region.notifyOnExit = true
        
        let trigger = UNLocationNotificationTrigger(region: region, repeats: true)

        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: trigger)
        
        UNUserNotificationCenter.current().add(request)
    }
    
    func cancelAllLocalNotifications() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
        UNUserNotificationCenter.current().removeAllDeliveredNotifications()
    }
}

struct LocalNotificationBootcamp: View {
    var body: some View {
        VStack(spacing: 40.0) {
            Button("Request permission") {
                NotificationManager.instance.requestAuthorization()
            }
            
            Button("Schedule Notification") {
                NotificationManager.instance.scheduleNotification()
            }
            
            Button("Cancel Notification") {
                NotificationManager.instance.cancelAllLocalNotifications()
            }
        }
        .onAppear {
            if #available(iOS 17.0, *) {
                UNUserNotificationCenter.current().setBadgeCount(0) { error in
                    if let error = error {
                        print("Error setting badge count: \(error.localizedDescription)")
                    }
                }
            } else {
                UIApplication.shared.applicationIconBadgeNumber = 0
            }
            
        }
    }
}

#Preview {
    LocalNotificationBootcamp()
}

//
//  ViewController.swift
//  UygulamaBildirim
//
//  Created by Ömer on 13.01.2026.
//

import UIKit
import UserNotifications

class ViewController: UIViewController {
    
    var izinKontrol: Bool = false

    override func viewDidLoad() {
        super.viewDidLoad()
        
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { (granted, error) in
            
            self.izinKontrol = granted
            
            if granted {
                print("İzin verildi")
            }else {
                print("İzin verilmemiştir")
            }
            
        }
        
        
    }

    @IBAction func bildirim(_ sender: Any) {
        
        
        UNUserNotificationCenter.current().getNotificationSettings { settings in
            
            if settings.authorizationStatus == .authorized {

                let icerik = UNMutableNotificationContent()
                icerik.title = "Başlık"
                icerik.subtitle = "Alt Başlık"
                icerik.body = "İçerik"
                icerik.badge = 1
                icerik.sound = .default
                    
            //Bildirim Süresi
                
             //   let tetikleme = UNTimeIntervalNotificationTrigger(     timeInterval: 5, repeats: false)
                
                
                var date = DateComponents()
                date.minute = 30
                date.second = 8
                
                let tetikleme = UNCalendarNotificationTrigger(dateMatching: date, repeats: true)

                let istek = UNNotificationRequest(
                    identifier: "BildirimOlusturma",
                    content: icerik,
                    trigger: tetikleme
                )

                UNUserNotificationCenter.current().add(istek)

            } else {
                print("Bildirim izni yok")
            }
        }
    }
    
}


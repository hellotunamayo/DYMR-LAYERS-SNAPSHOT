//
//  DYMR_VCD_GRADApp.swift
//  DYMR-VCD-GRAD
//
//  Created by 6-402-00 on 9/7/26.
//

import SwiftUI

@main
struct DYMR_VCD_GRADApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                Tab("Home", systemImage: "square.stack.3d.up") {
                    MainView()
                }
                
                Tab("Designer & Project", systemImage: "square.stack") {
                    ArtistListView()
                }
                
                Tab("Guestbook", systemImage: "book.pages") {
                    ArtistGuestbookListView()
                }
            }
        }
    }
}

//
//  IosDevFinderApp.swift
//  IosDevFinder
//
//  Created by Adham Raouf on 13/11/2026.
//

import SwiftUI

@main
struct IosDevFinderApp: App {
    
    let locationManager = LocationManager()
    
    var body: some Scene {
        WindowGroup {
            AppTabView()
                .environmentObject(locationManager)
        }
    }
}

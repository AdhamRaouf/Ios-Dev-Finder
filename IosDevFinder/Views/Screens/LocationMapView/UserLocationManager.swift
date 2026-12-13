//
//  UserLocationManager.swift
//  IosDevFinder
//
//  Created by Adham Raouf on 07/12/2026.
//

import Combine
import MapKit
import CoreLocation



final class UserLocationManager: NSObject, ObservableObject {
    
    private let manager = CLLocationManager()
    
    @Published var userLocation: CLLocation?
    @Published var authorizationStatus: CLAuthorizationStatus = .notDetermined
    @Published var alertItem: AlertItem?
    
    
    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyNearestTenMeters
        authorizationStatus = manager.authorizationStatus
        print("📍 Initial status:", authorizationStatus.rawValue)
    }
    
    func start() {
        switch manager.authorizationStatus {
            case .notDetermined:
                manager.requestWhenInUseAuthorization()
            case .authorizedWhenInUse, .authorizedAlways:
                manager.startUpdatingLocation()
            case .denied:
                print("📍 Permission denied")
                alertItem = AlertContext.locationDenied
            case .restricted:
                print("📍 Permission restricted")
                alertItem = AlertContext.locationRestricted
            @unknown default:
                break
        }
    }
}





extension UserLocationManager: CLLocationManagerDelegate {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        authorizationStatus = manager.authorizationStatus
        print("📍 Status changed:", authorizationStatus.rawValue)
        if authorizationStatus == .authorizedWhenInUse || authorizationStatus == .authorizedAlways {
            manager.startUpdatingLocation()
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else { return }
        print("📍 Got location:", location.coordinate)
        userLocation = location
        manager.stopUpdatingLocation() // remove if you want continuous updates
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("📍 Error:", error)
    }
    
}

    //
    //  LocationMapViewModel.swift
    //  IosDevFinder
    //
    //  Created by Adham Raouf on 26/11/2026.
    //

import Combine
import MapKit
import CoreLocation



final class LocationMapViewModel: ObservableObject {
    
    @Published var isShowingOnboardView = false
    @Published var isLoading = false
    @Published var alertItem: AlertItem?
    @Published var userLocationManager = UserLocationManager()

    var kHasSeenOnboardView = "hasSeenOnboardView"
    
    var hasSeenOnboardView: Bool {
        return UserDefaults.standard.bool(forKey: kHasSeenOnboardView)
    }
    
    
    func runStartupChecks() {
        if !hasSeenOnboardView {
            isShowingOnboardView = true
            UserDefaults.standard.set(true, forKey: kHasSeenOnboardView)
        } else {
            userLocationManager.start()
        }
    }
    
    
    func getLocations(for locationManager: LocationManager) {
        isLoading = true
        CloudKitManager.getLocation { result in
            DispatchQueue.main.async { [self] in
                isLoading = false
                switch result {
                    case .success(let locations):
                        locationManager.locations = locations
                    case .failure(let error):
                        print(error.localizedDescription)
                        alertItem = AlertContext.unableToGetLocations
                }
            }
        }
    }
}


public extension MKCoordinateRegion {
    static let defaultRegion = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.331516, longitude: -121.891054),
        span: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02))
}








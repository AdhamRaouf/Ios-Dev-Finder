//
//  LocationManager.swift
//  IosDevFinder
//
//  Created by Adham Raouf on 28/11/2026.
//

import Foundation
import Combine
import MapKit


final class LocationManager: ObservableObject {
    @Published var locations: [DDGLocation] = []
}

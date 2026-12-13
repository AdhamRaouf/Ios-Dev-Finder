    //
    //  IOS16-MapHandeling.swift
    //  IosDevFinder
    //
    //  Created by Adham Raouf on 26/11/2026.
    //

import SwiftUI
import MapKit


//
//@available(iOS, deprecated: 17.0, message: "Only used on iOS 16 and below")
//struct LegacyMapView: View {
//    let locations: [DDGLocation]
//    
//    @State private var region: MKCoordinateRegion = .defaultRegion
//    @State private var trackingMode: MapUserTrackingMode = .follow
//    
//    var body: some View {
//        Map(coordinateRegion: $region,
//            interactionModes: .all,
//            showsUserLocation: true,
//            userTrackingMode: $trackingMode,
//            annotationItems: locations) { location in
//            MapAnnotation(coordinate: location.location.coordinate,
//                          anchorPoint: CGPoint(x: 0.5, y: 1.0)) {
//                LocationPinView(location: location)
//            }
//        }
//    }
//}





@available(iOS, deprecated: 17.0, message: "Only used on iOS 16 and below")
struct LegacyMapView: View {
    let locations: [DDGLocation]
    let userLocation: CLLocation?
    
    @State private var region: MKCoordinateRegion = .defaultRegion
    @State private var trackingMode: MapUserTrackingMode = .follow
    
    var body: some View {
        Map(coordinateRegion: $region,
            interactionModes: .all,
            showsUserLocation: true,
            userTrackingMode: $trackingMode,
            annotationItems: locations) { location in
            MapAnnotation(coordinate: location.location.coordinate,
                          anchorPoint: CGPoint(x: 0.5, y: 1.0)) {
                LocationPinView(location: location)
            }
        }
            .onChange(of: userLocation) { newLocation in
                guard let coordinate = newLocation?.coordinate else { return }
                region = MKCoordinateRegion(
                    center: coordinate,
                    span: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02))
            }
    }
}

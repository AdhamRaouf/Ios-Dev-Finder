    //
    //  LocationMapView.swift
    //  IosDevFinder
    //
    //  Created by Adham Raouf on 13/11/2026.
    //

import SwiftUI
import MapKit


private extension MKCoordinateRegion {
    static let defaultRegion = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.331516, longitude: -121.891054),
        span: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02))
}

struct LocationMapView: View {
    
    @State private var locations: [DDGLocation] = []
    @State private var isLoading = false
    @State private var alertItem: AlertItem?
    
    var body: some View {
        ZStack {
            mapContent
                .ignoresSafeArea()
            
            VStack {
                LogoView()
                    .shadow(radius: 10)
                Spacer()
            }
            
            if isLoading { LoadingView() }
        }
        .alert(item: $alertItem, content: { alertItem in
            Alert(title: alertItem.title, message: alertItem.message, dismissButton: alertItem.dismissButton)
        })
        .onAppear {
            if locations.isEmpty { getLocations() }
        }
    }
    
    @ViewBuilder
    private var mapContent: some View {
        if #available(iOS 17.0, *) {
            ModernMapView(locations: locations)
        } else {
            LegacyMapView(locations: locations)
        }
    }
    
    private func getLocations() {
        isLoading = true
        CloudKitManager.getLocation { result in
            DispatchQueue.main.async {
                isLoading = false
                switch result {
                    case .success(let locations):
                        self.locations = locations
                    case .failure(let error):
                        print(error.localizedDescription)
                        alertItem = AlertContext.unableToGetLocations
                }
            }
        }
    }
}



#Preview {
    LocationMapView()
}


struct LogoView: View {
    var body: some View {
        Image(.ddgMapLogo)
            .resizable()
            .scaledToFit()
            .frame(height: 70)
            
    }
}



    // MARK: - iOS 17+
@available(iOS 17.0, *)
private struct ModernMapView: View {
    let locations: [DDGLocation]
    
    @State private var cameraPosition: MapCameraPosition = .region(.defaultRegion)
    
    var body: some View {
        Map(position: $cameraPosition) {
            ForEach(locations) { location in
                Annotation(location.name,
                           coordinate: location.location.coordinate,
                           anchor: .bottom) {
                    LocationPinView(location: location)
                }
            }
        }
    }
}

    // MARK: - iOS 16 and below
@available(iOS, deprecated: 17.0, message: "Only used on iOS 16 and below")
private struct LegacyMapView: View {
    let locations: [DDGLocation]
    
    @State private var region: MKCoordinateRegion = .defaultRegion
    
    var body: some View {
        Map(coordinateRegion: $region, annotationItems: locations) { location in
            MapAnnotation(coordinate: location.location.coordinate,
                          anchorPoint: CGPoint(x: 0.5, y: 1.0)) {
                LocationPinView(location: location)
            }
        }
    }
}

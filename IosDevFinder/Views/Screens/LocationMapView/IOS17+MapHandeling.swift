    //
    //  IOS17+MapHandeling.swift
    //  IosDevFinder
    //
    //  Created by Adham Raouf on 26/11/2026.
    //

import SwiftUI
import MapKit


@available(iOS 17.0, *)
struct ModernMapView: View {
    let locations: [DDGLocation]
    let userLocation: CLLocation?
    
    @State private var cameraPosition: MapCameraPosition = .region(.defaultRegion)
    @Namespace private var mapScope
    
        // Directions state
    @State private var selectedLocation: DDGLocation?
    @State private var route: MKRoute?
    @State private var animatedCoordinates: [CLLocationCoordinate2D] = []
    @State private var isCalculating = false
    @State private var isDrawing = false
    @State private var drawTask: Task<Void, Never>?
    @State private var showRouteError = false
    @State private var geometry: RouteGeometry?
    
    private let drawDuration: Double = 3.0 // seconds, change to make it slower or faster
    
    var body: some View {
        Map(position: $cameraPosition, scope: mapScope) {
            UserAnnotation {
                PulsingUserDot(color: .brandSecondary)
            }
            
            ForEach(locations) { location in
                Annotation(location.name,
                           coordinate: location.location.coordinate,
                           anchor: .bottom) {
                    LocationPinView(location: location)
                        .scaleEffect(selectedLocation?.id == location.id ? 1.2 : 1)
                        .animation(.spring, value: selectedLocation?.id)
                        .onTapGesture { select(location) }
                }
            }
            
            
                // Track (the empty bar)
            if let geometry {
                MapPolyline(coordinates: geometry.coordinates)
                    .stroke(.brandPrimary.opacity(0.25),
                            style: StrokeStyle(lineWidth: 8, lineCap: .round, lineJoin: .round))
            }
            
                // Fill (the progress)
            if animatedCoordinates.count > 1 {
                MapPolyline(coordinates: animatedCoordinates)
                    .stroke(.brandSecondary,
                            style: StrokeStyle(lineWidth: 8, lineCap: .round, lineJoin: .round))
            }
            
            
        }
        .mapControls {
            MapCompass(scope: mapScope)
        }
        .overlay(alignment: .bottomTrailing) {
            locateButton
                .padding(.trailing, 16)
                .padding(.bottom, 100)
        }
        .overlay(alignment: .bottom) {
            if let route, !isDrawing {
                routeInfoCard(for: route)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 100)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .overlay {
            if isCalculating { ProgressView() }
        }
        .mapScope(mapScope)
        .onChange(of: userLocation) { _, newLocation in
                // Don't steal the camera while a route is shown
            if route == nil { recenter(on: newLocation) }
        }
        .alert("Couldn't get directions", isPresented: $showRouteError) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("No route was found to that location.")
        }
    }
    
        // MARK: - Directions
    
    private func select(_ location: DDGLocation) {
        guard userLocation != nil else { return }
        guard selectedLocation?.id != location.id || route == nil else { return }
        selectedLocation = location
        calculateRoute(to: location.location)
    }
    
    private func calculateRoute(to destination: CLLocation) {
        guard let userLocation else { return }
        
            // Reset any previous route / animation
        drawTask?.cancel()
        route = nil
        animatedCoordinates = []
        geometry = nil

        
        let request = MKDirections.Request()
        request.source = MKMapItem(location: userLocation, address: nil)
        request.destination = MKMapItem(location: destination, address: nil)
        request.transportType = .automobile

        
        isCalculating = true
        Task {
            defer { isCalculating = false }
            do {
                let response = try await MKDirections(request: request).calculate()
                guard let fastest = response.routes.first else {
                    showRouteError = true
                    return
                }
                route = fastest
                
                    // 1. Zoom to fit the whole route
                withAnimation(.easeInOut(duration: 0.8)) {
                    cameraPosition = .rect(paddedRect(for: fastest))
                }
                    // 2. Then draw it
                animateRoute(fastest)
            } catch {
                print("🧭 Directions error:", error)
                showRouteError = true
            }
        }
    }
        
    
    private func animateRoute(_ route: MKRoute) {
        let geo = RouteGeometry(polyline: route.polyline)
        guard geo.coordinates.count > 1 else { return }
        
        geometry = geo          // shows the faint track immediately
        isDrawing = true
        
        drawTask = Task {
                // Wait for the camera zoom to finish
            try? await Task.sleep(for: .milliseconds(800))
            
            let start = Date()
            while !Task.isCancelled {
                    // Linear progress = constant speed, like a progress bar
                let progress = min(Date().timeIntervalSince(start) / drawDuration, 1)
                animatedCoordinates = geo.coordinates(upTo: progress)
                
                if progress >= 1 { break }
                try? await Task.sleep(for: .milliseconds(16)) // ~60 fps
            }
            
            if !Task.isCancelled {
                withAnimation { isDrawing = false }
            }
        }
    }
    
    
    
    private func clearRoute() {
        drawTask?.cancel()
        withAnimation {
            route = nil
            selectedLocation = nil
            animatedCoordinates = []
            geometry = nil
            isDrawing = false
        }
        recenter(on: userLocation)
    }
    
    private func paddedRect(for route: MKRoute) -> MKMapRect {
        let rect = route.polyline.boundingMapRect
        return rect.insetBy(dx: -rect.width * 0.3, dy: -rect.height * 0.3)
    }
    
        // MARK: - UI
    
    private func routeInfoCard(for route: MKRoute) -> some View {
        HStack(spacing: 16) {
            VStack(alignment: .leading, spacing: 2) {
                if let name = selectedLocation?.name {
                    Text(name).font(.headline)
                }
                Text("\(Duration.seconds(route.expectedTravelTime).formatted(.units(allowed: [.hours, .minutes], width: .abbreviated))) · \(Measurement(value: route.distance, unit: UnitLength.meters).formatted(.measurement(width: .abbreviated, usage: .road)))")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Button {
                clearRoute()
            } label: {
                Image(systemName: "xmark.circle.fill")
                    .font(.title2)
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16))
    }
    
    private var locateButton: some View {
        Button {
            recenter(on: userLocation)
        } label: {
            Image(systemName: "location.fill")
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(.brandPrimary)
                .frame(width: 48, height: 48)
        }
        .modifier(GlassCircleStyle(tint: .brandPrimary))
        .disabled(userLocation == nil)
        .opacity(userLocation == nil ? 0.5 : 1)
    }
    
    private func recenter(on location: CLLocation?) {
        guard let coordinate = location?.coordinate else { return }
        withAnimation {
            cameraPosition = .region(MKCoordinateRegion(
                center: coordinate,
                span: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02)))
        }
    }
}








extension MKPolyline {
    var coordinates: [CLLocationCoordinate2D] {
        var coords = [CLLocationCoordinate2D](repeating: kCLLocationCoordinate2DInvalid,
                                              count: pointCount)
        getCoordinates(&coords, range: NSRange(location: 0, length: pointCount))
        return coords
    }
}








struct RouteGeometry {
    let coordinates: [CLLocationCoordinate2D]
    private let cumulative: [Double]   // distance from start to each point
    private let total: Double
    
    init(polyline: MKPolyline) {
        let coords = polyline.coordinates
        var cumulative: [Double] = coords.isEmpty ? [] : [0]
        var sum = 0.0
        for i in stride(from: 1, to: coords.count, by: 1) {
            sum += MKMapPoint(coords[i]).distance(to: MKMapPoint(coords[i - 1]))
            cumulative.append(sum)
        }
        self.coordinates = coords
        self.cumulative = cumulative
        self.total = sum
    }
    
        /// Coordinates from the start up to `fraction` (0...1) of the route length,
        /// with the last point interpolated so the leading edge moves smoothly.
    func coordinates(upTo fraction: Double) -> [CLLocationCoordinate2D] {
        guard coordinates.count > 1, total > 0 else { return coordinates }
        let target = total * min(max(fraction, 0), 1)
        
        guard let idx = cumulative.firstIndex(where: { $0 >= target }), idx > 0 else {
            return Array(coordinates.prefix(2))
        }
        
        let segment = cumulative[idx] - cumulative[idx - 1]
        let t = segment > 0 ? (target - cumulative[idx - 1]) / segment : 0
        let a = coordinates[idx - 1]
        let b = coordinates[idx]
        let tip = CLLocationCoordinate2D(latitude: a.latitude + (b.latitude - a.latitude) * t,
                                         longitude: a.longitude + (b.longitude - a.longitude) * t)
        return Array(coordinates.prefix(idx)) + [tip]
    }
}

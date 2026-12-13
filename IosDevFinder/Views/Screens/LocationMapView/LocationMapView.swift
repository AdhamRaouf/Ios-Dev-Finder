    //
    //  LocationMapView.swift
    //  IosDevFinder
    //
    //  Created by Adham Raouf on 13/11/2026.
    //

import SwiftUI
import MapKit

struct LocationMapView: View {
    
    @EnvironmentObject private var locationManager: LocationManager
    @StateObject private var viewModel = LocationMapViewModel()

    
    var body: some View {
        ZStack {
            mapContent
                .ignoresSafeArea()
            
            VStack {
                LogoView(frameWidth: 125)
                    .shadow(radius: 10)
                Spacer()
            }
            
            if viewModel.isLoading { LoadingView() }
        }
        .sheet(isPresented: $viewModel.isShowingOnboardView, onDismiss: viewModel.userLocationManager.start) {
            OnboardView(isShowingOnboardView: $viewModel.isShowingOnboardView)
        }
        .alert(item: $viewModel.alertItem, content: { alertItem in
            Alert(title: alertItem.title, message: alertItem.message, dismissButton: alertItem.dismissButton)
        })
        .onAppear {
            if locationManager.locations.isEmpty { viewModel.getLocations(for: locationManager) }
            if !viewModel.isShowingOnboardView { viewModel.runStartupChecks() }

        }
    }
    
    @ViewBuilder
    private var mapContent: some View {
        if #available(iOS 17.0, *) {
            ModernMapView(locations: locationManager.locations,
                          userLocation: viewModel.userLocationManager.userLocation)
        } else {
            LegacyMapView(locations: locationManager.locations,
                          userLocation: viewModel.userLocationManager.userLocation)
        }
    }
}



#Preview {
    LocationMapView()
        .environmentObject(LocationManager())
}



//37.330642
//-121.888681

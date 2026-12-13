    //
    //  LocationListView.swift
    //  IosDevFinder
    //
    //  Created by Adham Raouf on 13/11/2026.
    //

import SwiftUI

struct LocationListView: View {
    
    
    @EnvironmentObject private var locationManager: LocationManager
    @State private var isLoading = false
    
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(locationManager.locations, id: \.id) { location in
                    NavigationLink(destination: LocationDetailView(location: location)) {
                        LocationCell(location: location)
                    }
                }
            }
            .navigationTitle("Grub Spot")
            .scrollIndicators(.hidden)
            .overlay {
                if isLoading { LoadingView() }
            }
        }
    }
}



#Preview {
    LocationListView()
        .environmentObject(LocationManager())
}

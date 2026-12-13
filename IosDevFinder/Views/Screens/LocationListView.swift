    //
    //  LocationListView.swift
    //  IosDevFinder
    //
    //  Created by Adham Raouf on 13/11/2026.
    //

import SwiftUI

struct LocationListView: View {
    var body: some View {
        NavigationStack {
            List {
                ForEach(0..<20) { item in
                    NavigationLink(destination: LocationDetailView()) {
                        LocationCell()
                    }
                }
            }
            .navigationTitle("Grub Spot")
            .scrollIndicators(ScrollIndicatorVisibility.hidden)
        }
    }
}



#Preview {
    LocationListView()
}

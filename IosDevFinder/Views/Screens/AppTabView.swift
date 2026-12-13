    //
    //  AppTabView.swift
    //  IosDevFinder
    //
    //  Created by Adham Raouf on 13/11/2026.
    //

import SwiftUI

struct AppTabView: View {
    var body: some View {
        TabView {
            LocationMapView()
                .tabItem {
                    Label("Map", systemImage: "map" )
                }
            
            LocationListView()
                .tabItem {
                    Label("Locations", systemImage: "building" )
                }
            
            
            NavigationStack {
                ProfileView()
            }
            .tabItem {
                Label("Profile", systemImage: "person" )
            }
        }
        .accentColor(.brandPrimary)
    }
}

#Preview {
    AppTabView()
}

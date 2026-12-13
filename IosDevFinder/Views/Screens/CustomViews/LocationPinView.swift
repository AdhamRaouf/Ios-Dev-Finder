//
//  LocationPinView.swift
//  IosDevFinder
//
//  Created by Adham Raouf on 23/11/2026.
//


import SwiftUI

struct LocationPinView: View {
    let location: DDGLocation

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Circle()
                    .fill(Color.white)
                    .frame(width: 40, height: 40)
                    .shadow(radius: 3)

                // Your own icon: add an image named "pin-icon" to Assets.xcassets
                
                if CloudKitManager.useMockData {
                    Image(location.StringSquareAsset)
                        .resizable()
                        .foregroundStyle(.red)
                        .scaledToFit()
                        .frame(width: 30, height: 30)
                        .clipShape(.circle)
                    
                } else {
                    Image(uiImage: location.squareImage)
                        .resizable()
                        .foregroundStyle(.red)
                        .scaledToFit()
                        .frame(width: 30, height: 30)
                        .clipShape(.circle)
                }     
            }

            // Small pointer under the circle
            Image(systemName: "triangle.fill")
                .font(.system(size: 10))
                .rotationEffect(.degrees(180))
                .foregroundStyle(.white)
                .offset(y: -3)
                .shadow(radius: 2)
        }
    }
}

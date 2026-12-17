    //
    //  LocationCell.swift
    //  IosDevFinder
    //
    //  Created by Adham Raouf on 17/11/2026.
    //
import SwiftUI

struct LocationCell: View {
    
    var location: DDGLocation
    
    
    var body: some View {
        HStack(spacing: 12) {
            if CloudKitManager.useMockData {
                Image(location.StringSquareAsset)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 80, height: 80)
                    .clipShape(Circle())

            } else {
                Image(uiImage: location.squareImage)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 80, height: 80)
                    .clipShape(Circle())
            }
            
            VStack(alignment: .leading, spacing: 8) {
                
                Text(location.name)
                    .font(.title.weight(.semibold))
                    .lineLimit(1)
                    .minimumScaleFactor(0.75)
 
                
                HStack(spacing: -10) {
                    ForEach(0..<5, id: \.self) { _ in
                        AvatarView(width: 34, height: 35, image: PlaceholderImage.avatar)
                            .overlay(Circle().stroke(Color(.systemBackground), lineWidth: 2))
                    }
                }
            }
            
        }
        .padding(.vertical, 8)
    }
}


#Preview {
    NavigationStack {
        NavigationLink(destination: LocationDetailView(location: DDGLocation(record: LocationsMocData.location))) {
            LocationCell(location: DDGLocation(record: LocationsMocData.location))
        }
    }
}

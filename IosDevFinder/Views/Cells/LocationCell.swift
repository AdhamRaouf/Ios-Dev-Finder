//
//  LocationCell.swift
//  IosDevFinder
//
//  Created by Adham Raouf on 17/11/2026.
//
import SwiftUI

struct LocationCell: View {
    var body: some View {
        HStack(spacing: 12) {
            Image(.defaultSquareAsset)
                .resizable()
                .scaledToFill()
                .frame(width: 80, height: 80)
                .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Test Location Name")
                    .font(.title2.weight(.semibold))
                    .lineLimit(1)
                    .minimumScaleFactor(0.75)
                    .frame(width: 200)
                
                HStack(spacing: -10) {
                    ForEach(0..<7, id: \.self) { _ in
                        AvatarView(size: 35)
                            .overlay(Circle().stroke(Color(.systemBackground), lineWidth: 2))
                    }
                }
            }
        }
        .padding(.vertical, 8)
    }
}


#Preview {
    LocationCell()
}

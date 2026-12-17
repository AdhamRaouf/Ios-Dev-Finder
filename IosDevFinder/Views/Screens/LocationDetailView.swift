    //
    //  LocationDetailView.swift
    //  IosDevFinder
    //
    //  Created by Adham Raouf on 16/11/2026.
    //

import SwiftUI


struct LocationDetailView: View {
    
    let columns = [GridItem(.flexible()),GridItem(.flexible()),GridItem(.flexible())]
    var location: DDGLocation

    var body: some View {
        VStack(spacing: 16) {
            
            if CloudKitManager.useMockData {
                MocBannerImageView(image: location.StringBannerAsset)
            } else {
                BannerImageView(image: location.bannerImage)
            }
            
            HStack {
                Label(location.address, systemImage: "mappin.and.ellipse")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Spacer()
            }
            .padding(.horizontal)
            
            
            Text(location.description)
                .lineLimit(3)
                .minimumScaleFactor(0.75)
                .padding(.horizontal)
            
            ZStack {
                Capsule()
                    .frame(height: 80)
                    .foregroundStyle(Color(.secondarySystemBackground))
                
                
                LazyHGrid(rows: [GridItem(.flexible())], spacing: 35) {
                    
                    Button {
                    } label: {
                        LcocationActionButton(color: .brandPrimary, imageName: "location.fill")
                    }
                    
                    Link(destination: URL(string: location.websiteURL)!, label: {
                        LcocationActionButton(color: .brandPrimary, imageName: "network")
                    })
                    
                    Button {
                    } label: {
                        LcocationActionButton(color: .brandPrimary, imageName: "phone.fill")
                    }
                    
                    Button {
                    } label: {
                        LcocationActionButton(color: .brandPrimary, imageName: "person.fill.checkmark")
                    }
                }
            }
            .padding(.horizontal)
            
            Text("Who's Here?")
                .bold()
                .font(.title2)
            
            ScrollView {
                LazyVGrid(columns: columns) {
                    ForEach(0..<20) { item in
                        FirstNameAvatarView(firstName: "Adham", image: PlaceholderImage.avatar)
                    }
                }
            }
        }
        .navigationTitle(location.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationView{
        LocationDetailView(location: DDGLocation(record: LocationsMocData.location))
    }
}



struct LcocationActionButton: View {
    
    var color: Color
    var imageName: String
    
    var body: some View {
        ZStack {
            Circle()
                .foregroundStyle(color)
                .frame(width: 60, height: 60)
            Image(systemName: imageName)
                .resizable()
                .scaledToFit()
                .foregroundStyle(.white)
                .frame(width: 25, height: 25)
            
        }
    }
}



struct FirstNameAvatarView: View {
    
    var firstName: String
    var image: UIImage
    var body: some View {
        VStack {
            AvatarView(width: 64, height: 64, image: image)
            Text(firstName)
                .bold()
                .lineLimit(1)
                .minimumScaleFactor(0.75)
            
        }
    }
}




struct MocBannerImageView: View {
    
    var image: String
    
    var body: some View {
        
        Image(image)
            .resizable()
            .scaledToFill()
            .frame(height: 120)

    }
}


struct BannerImageView: View {
    
    var image: UIImage
    
    var body: some View {
        
        Image(uiImage: image)
            .resizable()
            .scaledToFill()
            .frame(height: 120)
        
    }
}

    //
    //  LocationDetailView.swift
    //  IosDevFinder
    //
    //  Created by Adham Raouf on 16/11/2026.
    //

import SwiftUI
internal import System

struct LocationDetailView: View {
    
    let columns = [GridItem(.flexible()),GridItem(.flexible()),GridItem(.flexible())]
    
    var body: some View {
        VStack(spacing: 16) {
            
            
            BannerImageView(image: .defaultBannerAsset)
            
            
            HStack {
                Label("123 Main Street", systemImage: "mappin.and.ellipse")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Spacer()
            }
            .padding(.horizontal)
            
            
            Text("Tis is a test description. Tis is a test description. Tis is a test description. Tis is a test description. Tis is a test description. Tis is a test description.")
                .lineLimit(3)
                .minimumScaleFactor(0.75)
                .padding(.horizontal)
            
            
            
            
            
            
            ZStack {
                Capsule()
                    .frame(height: 80)
                    .foregroundStyle(Color(.secondarySystemBackground))
                
                
                
                
//                HStack(spacing: 30) {
                LazyHGrid(rows: [GridItem(.flexible())], spacing: 35) {
                    
                    Button {
                        
                    } label: {
                        LcocationActionButton(color: .brandPrimary, imageName: "location.fill")
                    }
                    
                    
                    
                    Link(destination: URL(filePath: "https://www.apple.com")!, label: {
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
                        FirstNameAvatarView(firstName: "Adham")
                        
                    }

                    
                }
            }
            
        }
        .navigationTitle("Location Name")
        .navigationBarTitleDisplayMode(.inline)
        
    }
}

#Preview {
    NavigationView{
        LocationDetailView()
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
    
    var body: some View {
        VStack {
            AvatarView(size: 64)
            Text(firstName)
                .bold()
                .lineLimit(1)
                .minimumScaleFactor(0.75)
            
        }
    }
}




struct BannerImageView: View {
    
    var image: ImageResource
    
    var body: some View {
        Image(image)
            .resizable()
            .scaledToFill()
            .frame(height: 120)

    }
}




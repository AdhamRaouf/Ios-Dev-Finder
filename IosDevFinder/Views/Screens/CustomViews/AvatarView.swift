//
//  AvatarView.swift
//  IosDevFinder
//
//  Created by Adham Raouf on 17/11/2026.
//

import SwiftUI

struct AvatarView: View {
    var width: CGFloat
    var height: CGFloat
    var image: UIImage
    var body: some View {
        Image(uiImage: image)
            .resizable()
            .scaledToFill()
            .frame(width: width, height: height)
            .clipShape(Circle())
    }
}



#Preview {
    AvatarView(width: 90, height: 90, image: PlaceholderImage.avatar)
}

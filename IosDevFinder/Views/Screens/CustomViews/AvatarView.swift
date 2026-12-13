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

    var body: some View {
        Image(.defaultAvatar)
            .resizable()
            .scaledToFit()
            .frame(width: width, height: height)
            .clipShape(Circle())
    }
}



#Preview {
    AvatarView(width: 90, height: 90)
}

//
//  AvatarView.swift
//  IosDevFinder
//
//  Created by Adham Raouf on 17/11/2026.
//

import SwiftUI

struct AvatarView: View {
    var size: CGFloat
    var body: some View {
        Image(.defaultAvatar)
            .resizable()
            .scaledToFit()
            .frame(width: size, height: size)
            .clipShape(Circle())
    }
}



#Preview {
    AvatarView(size: 90)
}

//
//  LogoView.swift
//  IosDevFinder
//
//  Created by Adham Raouf on 26/11/2026.
//

import SwiftUI

struct LogoView: View {
    var frameWidth: CGFloat
    var body: some View {
        Image(.ddgMapLogo)
            .resizable()
            .scaledToFit()
            .frame(width: frameWidth)
            
    }
}

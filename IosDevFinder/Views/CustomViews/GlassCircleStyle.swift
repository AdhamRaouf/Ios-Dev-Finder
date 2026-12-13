//
//  GlassCircleStyle.swift
//  IosDevFinder
//
//  Created by Adham Raouf on 07/12/2026.
//

import SwiftUI

struct GlassCircleStyle: ViewModifier {
    let tint: Color
    
    func body(content: Content) -> some View {
        if #available(iOS 26.0, *) {
            content
                .glassEffect(.regular.tint(tint.opacity(0.15)).interactive(), in: .circle)
        } else {
            content
                .background(.ultraThinMaterial, in: Circle())
                .overlay(Circle().stroke(tint, lineWidth: 1.5))
                .shadow(color: .black.opacity(0.15), radius: 4, y: 2)
        }
    }
}

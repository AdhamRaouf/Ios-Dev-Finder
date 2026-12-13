//
//  PulsingUserDot.swift
//  IosDevFinder
//
//  Created by Adham Raouf on 07/12/2026.
//

import SwiftUI

struct PulsingUserDot: View {
    let color: Color
    @State private var pulse = false
    
    var body: some View {
        ZStack {
            Circle()
                .fill(color.opacity(0.3))
                .frame(width: 40, height: 40)
                .scaleEffect(pulse ? 1.5 : 0.8)
                .opacity(pulse ? 0 : 1)
            Circle()
                .fill(color)
                .frame(width: 16, height: 16)
                .overlay(Circle().stroke(.white, lineWidth: 3))
        }
        .onAppear {
            withAnimation(.easeOut(duration: 1).repeatForever(autoreverses: false)) {
                pulse = true
            }
        }
    }
}

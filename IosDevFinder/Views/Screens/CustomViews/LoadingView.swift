//
//  LoadingView.swift
//  IosDevFinder
//
//  Created by Adham Raouf on 23/11/2026.
//


import SwiftUI

struct LoadingView: View {
    var body: some View {
        ZStack {
            Color(.systemBackground)
                .opacity(0.8)
                .ignoresSafeArea()

            ProgressView()
                .progressViewStyle(.circular)
                .scaleEffect(1.8)
        }
    }
}
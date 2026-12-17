//
//  CenteredAlertView.swift
//  IosDevFinder
//
//  Created by Adham Raouf on 14/12/2026.
//


import SwiftUI

struct CenteredAlertView: View {
    let item: AlertItem
    let onDismiss: () -> Void
    
    var body: some View {
        VStack(spacing: 12) {
            item.title
                .font(.headline)
            
            item.message
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            Button(action: onDismiss) {
                Text("Ok")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 44)
                    .background(.brandPrimary, in: Capsule())
            }
            .padding(.top, 8)
        }
        .multilineTextAlignment(.center)
        .padding(20)
        .frame(maxWidth: 300)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 28))
        .shadow(color: .black.opacity(0.2), radius: 20, y: 10)
        .accessibilityAddTraits(.isModal)
    }
}

extension View {
    func centeredAlert(item: Binding<AlertItem?>) -> some View {
        overlay {
            ZStack {
                if let alertItem = item.wrappedValue {
                    Color.black.opacity(0.4)
                        .ignoresSafeArea()
                        .transition(.opacity)
                    
                    CenteredAlertView(item: alertItem) {
                        item.wrappedValue = nil
                    }
                    .transition(.scale(scale: 0.9).combined(with: .opacity))
                }
            }
            .animation(.spring(response: 0.35, dampingFraction: 0.85),
                       value: item.wrappedValue?.id)
        }
    }
}

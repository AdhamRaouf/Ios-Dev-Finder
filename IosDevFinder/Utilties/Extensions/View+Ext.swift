//
//  View+Ext.swift
//  IosDevFinder
//
//  Created by Adham Raouf on 17/11/2026.
//

import SwiftUI


extension View {
    func ProfileNameStyle() -> some View {
        self.modifier(ProfileNameText())
    }
    
    
    func dismissKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}

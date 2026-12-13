//
//  CustomModifiers.swift
//  IosDevFinder
//
//  Created by Adham Raouf on 17/11/2026.
//

import SwiftUI




struct ProfileNameText: ViewModifier {
    func body(content: Content) -> some View {
        content
            .bold()
            .font(.system(size: 32, weight: .bold))
            .minimumScaleFactor(0.75)
        
    }
}

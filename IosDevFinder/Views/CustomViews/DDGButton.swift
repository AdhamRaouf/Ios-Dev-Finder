//
//  DDGButton.swift
//  IosDevFinder
//
//  Created by Adham Raouf on 17/11/2026.
//

import SwiftUI

struct DDGButton: View {
    
    var title: String
    
    var body: some View {
        Text(title)
            .padding()
            .padding(.horizontal)
            .bold()
            .frame(width: 380)
            .background(.brandPrimary)
            .clipShape(.rect(cornerRadius: 10))
            .foregroundStyle(.white)

    }
}

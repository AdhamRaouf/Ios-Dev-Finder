import SwiftUI

struct LocationPinView: View {
    let location: DDGLocation

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Circle()
                    .fill(Color.white)
                    .frame(width: 40, height: 40)
                    .shadow(radius: 3)

                // Your own icon: add an image named "pin-icon" to Assets.xcassets
                Image("pin-icon")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 24, height: 24)
            }

            // Small pointer under the circle
            Image(systemName: "triangle.fill")
                .font(.system(size: 10))
                .rotationEffect(.degrees(180))
                .foregroundStyle(.white)
                .offset(y: -3)
                .shadow(radius: 2)
        }
    }
}
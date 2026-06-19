//
//  CustomButtonStyle.swift
//  BingoShow
//
//  Created by Alan Silva on 23/12/25.
//

import Foundation
import SwiftUI

struct CustomButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.horizontal, 40)
            .padding(.vertical, 15)
            .background(Color.blue)
            .foregroundColor(.white)
            .clipShape(Capsule()) // Gives rounded ends
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0) // Adds a press effect
            .shadow(color: Color.blue.opacity(0.3), radius: 10, x: 0, y: 5)
    }
}

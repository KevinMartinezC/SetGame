//
//  Shape+Extentions.swift
//  SetGame
//
//  Created by KevinMartinez on 11/3/25.
//

import SwiftUI

extension Shape {
    @ViewBuilder
    func applyShading(for card: Card) -> some View {
        switch card.shading {
        case .solid:
            fill(card.color.value)
        case .striped:
            fill(card.color.value.opacity(0.3))
        case .open:
            stroke(card.color.value, lineWidth: 2)
        }
    }
}

//
//  CardView.swift
//  SetGame
//
//  Created by KevinMartinez on 10/30/25.
//

import SwiftUI

struct CardView: View {
    let card: Card
    let isSelected: Bool
    let selectionState: SelectionState

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.white)
                RoundedRectangle(cornerRadius: 10)
                    .stroke(
                        borderColor,
                        lineWidth:
                            borderWidth(for: geometry.size)
                    )
                
                VStack(spacing: geometry.size.height * 0.05) {
                    ForEach(0..<card.number.rawValue , id: \.self){ _ in
                        shapeView(for: card, size: geometry.size)
                    }
                }.padding(geometry.size.width * 0.05)
            }
        }
    }

    private var borderColor: Color {
        if !isSelected {
            return .gray
        }

        switch selectionState {
        case .partial:
            return .blue
        case .matchingSet:
            return .green
        case .nonMatchingSet:
            return .red
        }
    }

    private func borderWidth(for size: CGSize) -> CGFloat {
        if !isSelected {
            return 1
        }

        return min(size.width, size.height) * 0.05
    }
}

@ViewBuilder
func shapeView(for card: Card, size: CGSize) -> some View {
    Group {
        switch card.shape {
        case .diamond:
            Diamond()
                .applyShading(for: card)
        case .squiggle:
            SquiggleShape()
                .applyShading(for: card)
        case .oval:
            Capsule()
                .applyShading(for: card)
        }
    }
    .aspectRatio(2.0, contentMode: .fit)
}

#Preview {
    CardView(
        card: Card(
            number: CardNumber.one,
            shape: CardShape.squiggle,
            shading: CardShading.solid,
            color: CardColor.red
        ),
        isSelected: false,
        selectionState: .partial
    )
}

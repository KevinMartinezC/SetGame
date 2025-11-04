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
    let namespace: Namespace.ID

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
                    ForEach(0..<card.number.rawValue, id: \.self) { _ in
                        shapeView(for: card, size: geometry.size)
                    }
                }
                .padding(geometry.size.width * 0.05)
                .scaleEffect(matchScale)
                .opacity(mismatchOpacity)

            }
        }
        .animation(animationForState, value: selectionState)
        .animation(animationForState, value: isSelected)
    }

    private var matchScale: CGFloat {
        isSelected && selectionState == .matchingSet ? 1.1 : 1.0
    }

    private func borderWidth(for size: CGSize) -> CGFloat {
        isSelected ? min(size.width, size.height) * 0.05 : 1
    }

    private var mismatchOpacity: Double {
        isSelected && selectionState == .nonMatchingSet ? 0.5 : 1.0
    }

    private var animationForState: Animation {
        switch selectionState {
        case .matchingSet:
            return .easeInOut(duration: 0.5).repeatCount(3, autoreverses: true)

        case .nonMatchingSet:
            return .easeInOut(duration: 0.15).repeatCount(5, autoreverses: true)

        case .partial:
            return .default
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
        selectionState: .partial,
        namespace: Namespace().wrappedValue
    )
}

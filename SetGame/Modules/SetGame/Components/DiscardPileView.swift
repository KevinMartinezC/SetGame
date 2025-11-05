//
//  DiscardPileView.swift
//  SetGame
//
//  Created by KevinMartinez on 11/4/25.
//

import SwiftUI

struct DiscardPileView: View {
    let discardedCards: [Card]
    let namespace: Namespace.ID

    var body: some View {
        VStack {
            ZStack {
                if !discardedCards.isEmpty {
                    stackedCards

                    if let topCard = discardedCards.last {
                        CardView(
                            card: topCard,
                            isSelected: false,
                            selectionState: .partial,
                            namespace: namespace
                        )
                        .matchedGeometryEffect(
                            id: "discard",
                            in: namespace
                        )
                    }
                } else {
                    EmptyStackView()
                        .matchedGeometryEffect(
                            id: "discard",
                            in: namespace
                        )
                }
            }
            .aspectRatio(2 / 3, contentMode: .fit)

            Text("Discard: \(discardedCards.count)")
                .font(.title3)
                .foregroundColor(.secondary)
                .padding(.top, 6)
        }
        .frame(maxWidth: 100)
    }

    private var stackedCards: some View {
        ForEach(
            0..<min(3, discardedCards.count),
            id: \.self
        ) { offset in
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray, lineWidth: 1)
                )
                .offset(
                    x: CGFloat(offset) * 1.5,
                    y: CGFloat(offset) * 1.5
                )
        }
    }
}

#Preview {
    DiscardPileView(
        discardedCards: [
            Card(number: .one, shape: .diamond, shading: .solid, color: .green),
            Card(number: .two, shape: .oval, shading: .striped, color: .red),
            Card(
                number: .three,
                shape: .squiggle,
                shading: .open,
                color: .purple
            ),
        ],
        namespace: Namespace().wrappedValue
    )
}

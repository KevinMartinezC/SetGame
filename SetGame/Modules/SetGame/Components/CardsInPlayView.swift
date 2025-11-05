//
//  CardsInPlayView.swift
//  SetGame
//
//  Created by KevinMartinez on 11/4/25.
//

import SwiftUI

struct CardsInPlayView: View {
    let cardsInPlay: [Card]
    let dealtCards: Set<UUID>
    let cardNamespace: Namespace.ID
    let isCardSelected: (Card) -> Bool
    let selectionState: SelectionState
    let onCardTap: (Card) -> Void

    var body: some View {
        GeometryReader { geometry in
            ScrollView {
                LazyVGrid(
                    columns: Array(
                        repeating: GridItem(.flexible(), spacing: 8),
                        count: columns(for: cardsInPlay.count)
                    ),
                    spacing: 8
                ) {
                    ForEach(cardsInPlay) { card in
                        CardView(
                            card: card,
                            isSelected: isCardSelected(card),
                            selectionState: selectionState,
                            namespace: cardNamespace
                        )
                        .aspectRatio(2 / 3, contentMode: .fit)
                        .matchedGeometryEffect(id: card.id, in: cardNamespace)
                        .transition(
                            .asymmetric(
                                insertion: dealtCards.contains(card.id)
                                    ? .identity
                                    : .scale.combined(with: .opacity),
                                removal: .identity
                            )
                        )
                        .onTapGesture {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                onCardTap(card)
                            }
                        }
                    }
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
            }
        }
    }

    // MARK: - Helpers
    private func columns(for count: Int) -> Int {
        if count <= 12 {
            return 4
        } else if count <= 18 {
            return 5
        } else {
            return 6
        }
    }
}

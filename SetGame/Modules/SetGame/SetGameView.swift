//
//  ContentView.swift
//  SetGame
//
//  Created by KevinMartinez on 10/29/25.
//

import SwiftUI

struct SetGameView: View {
    @StateObject private var viewModel = SetGameViewModel()
    @Namespace private var cardNamespace
    @State private var dealtCards: Set<UUID> = []

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Button("New Game") {
                    dealtCards.removeAll()
                    withAnimation(.easeInOut(duration: 0.6)) {
                        viewModel.newGame()
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) {
                        dealtCards = Set(
                            viewModel.game.cardsInPlay.map { $0.id }
                        )
                    }
                }
                .buttonStyle(.borderedProminent)

                Spacer()

                Button("Shuffle") {
                    withAnimation(.easeInOut(duration: 0.8)) {
                        viewModel.shuffle()
                    }
                }
                .buttonStyle(.bordered)
            }
            .padding()

            CardsInPlayView(
                cardsInPlay: viewModel.game.cardsInPlay,
                dealtCards: dealtCards,
                cardNamespace: cardNamespace,
                isCardSelected: viewModel.isSelected,
                selectionState: viewModel.game.selectionState(),
                onCardTap: { card in
                    viewModel.selectCard(card: card)
                }
            )

            HStack(spacing: 20) {
                DeckView(
                    deckCount: viewModel.game.deck.count,
                    namespace: cardNamespace,
                    onTap: {
                        guard !viewModel.game.deck.isEmpty else { return }
                        withAnimation(.easeInOut(duration: 0.6)) {
                            viewModel.dealThreeMore()
                        }
                    }
                )

                Spacer()

                DiscardPileView(
                    discardedCards: viewModel.game.discardedCards,
                    namespace: cardNamespace
                )
            }
            .padding()
            .background(Color(.systemBackground))
        }
    }
}

#Preview {
    SetGameView()
}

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
            topControls
            cardsInPlayView
            bottomDeckAndDiscard
        }
    }

    // MARK: - Top Controls
    private var topControls: some View {
        HStack {
            Button("New Game") {
                dealtCards.removeAll()
                withAnimation(.easeInOut(duration: 0.6)) {
                    viewModel.newGame()
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) {
                    dealtCards = Set(viewModel.game.cardsInPlay.map { $0.id })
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
    }

    // MARK: - Cards in Play
    private var cardsInPlayView: some View {
        GeometryReader { geometry in
            ScrollView {
                LazyVGrid(
                    columns: Array(
                        repeating: GridItem(.flexible(), spacing: 8),
                        count: columns(for: viewModel.game.cardsInPlay.count)
                    ),
                    spacing: 8
                ) {
                    ForEach(viewModel.game.cardsInPlay) { card in
                        CardView(
                            card: card,
                            isSelected: viewModel.isSelected(card),
                            selectionState: viewModel.game.selectionState(),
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
                                viewModel.selectCard(card: card)
                            }
                        }
                    }
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
            }
        }
    }

    // MARK: - Bottom Deck & Discard
    private var bottomDeckAndDiscard: some View {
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

            // Discard Pile
            DiscardPileView(
                discardedCards: viewModel.game.discardedCards,
                namespace: cardNamespace
            )
        }
        .padding()
        .background(Color(.systemBackground))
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

#Preview {
    SetGameView()
}

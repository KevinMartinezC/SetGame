//
//  ContentView.swift
//  SetGame
//
//  Created by KevinMartinez on 10/29/25.
//

import SwiftUI

struct SetGameView: View {
    @StateObject private var viewModel: SetGameViewModel = .init()
    @Namespace private var cardNamespace
    @State private var dealtCards: Set<UUID> = []

    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 8) {
                topControlls
                HStack(spacing: 12) {
                    deckView
                }
                .padding(.horizontal, 8)

                ScrollView {
                    let cardCount = viewModel.game.cardsInPlay.count
                    let columns = columnsForCardCount(
                        cardCount,
                        geometry: geometry
                    )

                    LazyVGrid(
                        columns: Array(
                            repeating: GridItem(.flexible(), spacing: 8),
                            count: columns
                        ),
                        spacing: 8
                    ) {
                        ForEach(viewModel.game.cardsInPlay) { card in
                            CardView(
                                card: card,
                                isSelected: viewModel.isSelected(card),
                                selectionState: viewModel.game.selectionState()
                            )
                            .aspectRatio(2 / 3, contentMode: .fit)
                            .onTapGesture {
                                viewModel.selectCard(card: card)
                            }
                        }
                    }
                }
            }
        }
    }

    // Mark - Top Controls
    private var topControlls: some View {
        HStack {
            Button("New Game") {
                dealtCards.removeAll()
                withAnimation(.easeInOut(duration: 0.6)) {
                    viewModel.newGame()
                }

                DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                    dealtCards = Set(viewModel.game.cardsInPlay.map { $0.id })
                }
            }
            .buttonStyle(.borderedProminent)

            Spacer()

            Button("Shuffle") {
                withAnimation(.easeInOut(duration: 0.6)) {
                    viewModel.shuffle()
                }
            }.buttonStyle(.bordered)
        }.padding(.horizontal)
    }

    //Mark - Deck
    private var deckView: some View {
        VStack {
            ZStack {
                if !viewModel.game.deck.isEmpty {
                    ForEach(0..<min(3, viewModel.game.deck.count), id: \.self) {
                        offset in
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.blue.opacity(0.3))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.blue, lineWidth: 2)
                            )
                            .offset(
                                x: CGFloat(offset) * 2,
                                y: CGFloat(offset) * 2
                            )

                    }
                    Color.clear.matchedGeometryEffect(
                        id: "deck",
                        in: cardNamespace
                    )
                } else {
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.gray.opacity(0.3), lineWidth: 2)
                        .overlay(Text("Empty")).foregroundColor(.gray)
                }
            }
            .aspectRatio(2 / 3, contentMode: .fit)
            .onTapGesture {
                guard !viewModel.game.deck.isEmpty else { return }
                withAnimation(.easeInOut(duration: 0.6)) {
                    viewModel.dealThreeMore()
                }
            }

            Text("\(viewModel.game.deck.count)")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    SetGameView()
}

//
//  DeckView.swift
//  SetGame
//
//  Created by KevinMartinez on 11/4/25.
//

import SwiftUI

struct DeckView: View {
    let deckCount: Int
    let namespace: Namespace.ID
    let onTap: () -> Void

    var body: some View {
        VStack {
            ZStack {
                if deckCount > 0 {
                    ForEach(
                        0..<min(3, deckCount),
                        id: \.self
                    ) { offset in
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.blue.opacity(0.3))
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.blue, lineWidth: 2)
                            )
                            .offset(
                                x: CGFloat(offset) * 1.5,
                                y: CGFloat(offset) * 1.5
                            )
                    }
                    Color.clear
                        .matchedGeometryEffect(
                            id: "deck",
                            in: namespace
                        )
                } else {
                    EmptyStackView()
                }
            }
            .aspectRatio(2 / 3, contentMode: .fit)
            .onTapGesture(perform: onTap)

            Text("Deck: \(deckCount)")
                .font(.title3)
                .foregroundColor(.secondary)
                .padding(.top, 6)
        }
        .frame(maxWidth: 100)
    }
}

#Preview {
    DeckView(
        deckCount: 25,
        namespace: Namespace().wrappedValue,
        onTap: {}
    )
    .padding()
}

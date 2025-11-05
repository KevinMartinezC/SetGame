//
//  EmptyStackView.swift
//  SetGame
//
//  Created by KevinMartinez on 11/4/25.
//

import SwiftUI

struct EmptyStackView: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 8)
            .stroke(Color.gray.opacity(0.3), lineWidth: 2)
            .overlay(
                Text("Empty")
                    .font(.title3.italic())
                    .foregroundColor(.gray)
            )
    }
}

#Preview {
    EmptyStackView()
        .frame(width: 100, height: 150)
}

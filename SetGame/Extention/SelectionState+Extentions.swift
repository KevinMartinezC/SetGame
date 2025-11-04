//
//  SelectionState+Extentions.swift
//  SetGame
//
//  Created by KevinMartinez on 11/4/25.
//

import SwiftUI

extension SelectionState {
    var animation: Animation {
        switch self {
        case .matchingSet:
            return .easeInOut(duration: 0.5).repeatCount(3, autoreverses: true)
        case .nonMatchingSet:
            return .easeInOut(duration: 0.15).repeatCount(5, autoreverses: true)
        case .partial:
            return .default
        }
    }

    var borderColor: Color {
        switch self {
        case .partial:
            return .blue
        case .matchingSet:
            return .green
        case .nonMatchingSet:
            return .red
        }
    }
}

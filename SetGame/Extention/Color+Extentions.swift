//
//  Color+Extentions.swift
//  SetGame
//
//  Created by KevinMartinez on 11/3/25.
//

import SwiftUI

extension CardColor {
    var value: Color {
        switch self {
        case .red:
            return .red
        case .green:
            return .green
        case .purple:
            return .purple
        }
    }
}

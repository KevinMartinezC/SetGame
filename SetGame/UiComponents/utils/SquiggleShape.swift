//
//  SquiggleShape.swift
//  SetGame
//
//  Created by KevinMartinez on 11/3/25.
//

import SwiftUI

struct SquiggleShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()

        // Original dimentions from the squiggle
        let originalWidth: CGFloat = 109.0  // from 5.0 to 114.4 aprox
        let originalHeight: CGFloat = 60.0  // from 9.7 to 65.6 aprox

        let point = rect.pointScaler(
            originalWidth: originalWidth,
            originalHeight: originalHeight
        )

        // Starting point
        path.move(to: point(104.0, 15.0))

        // Climbing curves
        path.addCurve(
            to: point(63.0, 54.0),
            control1: point(112.4, 36.9),
            control2: point(89.7, 60.8)
        )

        path.addCurve(
            to: point(27.0, 53.0),
            control1: point(52.3, 51.3),
            control2: point(42.2, 42.0)
        )

        path.addCurve(
            to: point(5.0, 40.0),
            control1: point(9.6, 65.6),
            control2: point(5.4, 58.3)
        )

        path.addCurve(
            to: point(36.0, 12.0),
            control1: point(4.6, 22.0),
            control2: point(19.1, 9.7)
        )

        path.addCurve(
            to: point(89.0, 14.0),
            control1: point(59.2, 15.2),
            control2: point(61.9, 31.5)
        )

        path.addCurve(
            to: point(104.0, 15.0),
            control1: point(95.3, 10.0),
            control2: point(100.9, 6.9)
        )

        path.closeSubpath()

        return path
    }
}

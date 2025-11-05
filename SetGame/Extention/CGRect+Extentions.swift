//
//  CGRect+Extentions.swift
//  SetGame
//
//  Created by KevinMartinez on 11/5/25.
//

import SwiftUI

extension CGRect {
    func pointScaler(originalWidth: CGFloat, originalHeight: CGFloat) -> (
        CGFloat, CGFloat
    ) -> CGPoint {
        let scaleX = self.width / originalWidth
        let scaleY = self.height / originalHeight
        return { x, y in
            CGPoint(
                x: self.minX + (x * scaleX),
                y: self.minY + (y * scaleY)
            )
        }
    }
}

//
//  ScreenPosition.swift
//  DropMenuKit
//
//  Created by tanxl on 2025/12/5.
//

import Foundation

public enum ScreenPosition {
    case topLeft
    case topRight
    case bottomLeft
    case bottomRight
    case centerLeft
    case centerRight
    case topCenter
    case bottomCenter
    case center
}

public extension CGRect {
    
    private enum HorizontalPosition {
        case left, center, right
    }
    
    private enum VerticalPosition {
        case top, center, bottom
    }
    
    /// 判断 CGRect 在屏幕中的位置
    /// - Parameter screenBounds: 屏幕边界，默认使用主屏幕
    /// - Returns: 位置枚举
    func screenPosition(in screenBounds: CGRect = UIScreen.main.bounds) -> ScreenPosition {
        let centerX = midX
        let centerY = midY
        let horizontalThreshold = screenBounds.width * 0.33  // 左右分界阈值
        let verticalThreshold = screenBounds.height * 0.33   // 上下分界阈值
        
        // 判断水平位置
        let horizontalPosition: HorizontalPosition
        if centerX < screenBounds.minX + horizontalThreshold {
            horizontalPosition = .left
        } else if centerX > screenBounds.maxX - horizontalThreshold {
            horizontalPosition = .right
        } else {
            horizontalPosition = .center
        }
        
        // 判断垂直位置
        let verticalPosition: VerticalPosition
        if centerY < screenBounds.minY + verticalThreshold {
            verticalPosition = .top
        } else if centerY > screenBounds.maxY - verticalThreshold {
            verticalPosition = .bottom
        } else {
            verticalPosition = .center
        }
        
        // 组合判断
        switch (verticalPosition, horizontalPosition) {
        case (.top, .left):
            return .topLeft
        case (.top, .right):
            return .topRight
        case (.top, .center):
            return .topCenter
        case (.bottom, .left):
            return .bottomLeft
        case (.bottom, .right):
            return .bottomRight
        case (.bottom, .center):
            return .bottomCenter
        case (.center, .left):
            return .centerLeft
        case (.center, .right):
            return .centerRight
        case (.center, .center):
            return .center
        }
    }
    
    /// 简化版：仅判断四个角
    /// - Parameter screenBounds: 屏幕边界
    /// - Returns: 位置枚举（仅返回四个角）
    func screenCornerPosition(in screenBounds: CGRect = UIScreen.main.bounds) -> ScreenPosition {
        let centerX = midX
        let centerY = midY
        
        let screenCenterX = screenBounds.midX
        let screenCenterY = screenBounds.midY
        
        let isLeft = centerX < screenCenterX
        let isTop = centerY < screenCenterY
        
        switch (isTop, isLeft) {
        case (true, true):
            return .topLeft
        case (true, false):
            return .topRight
        case (false, true):
            return .bottomLeft
        case (false, false):
            return .bottomRight
        }
    }
}

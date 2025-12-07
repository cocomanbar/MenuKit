//
//  MenuPosition.swift
//  DropMenuKit
//
//  Created by tanxl on 2025/12/5.
//

import Foundation

public enum MenuPosition {
    case auto(sourceRect: CGRect, offset: CGFloat = 8)
    case above(sourceRect: CGRect, offset: CGFloat = 8)
    case below(sourceRect: CGRect, offset: CGFloat = 8)
}

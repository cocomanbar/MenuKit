//
//  UIColor.swift
//  MenuKit_Example
//
//  Created by tanxl on 2025/12/5.
//  Copyright © 2025 CocoaPods. All rights reserved.
//

import UIKit

extension UIColor {
    
    static var random: UIColor {
        return UIColor(
            red: .random(in: 0...1),
            green: .random(in: 0...1),
            blue: .random(in: 0...1),
            alpha: 1.0
        )
    }
}

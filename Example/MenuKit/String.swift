//
//  String.swift
//  MenuKit_Example
//
//  Created by tanxl on 2025/12/5.
//  Copyright © 2025 CocoaPods. All rights reserved.
//

import Foundation

extension String {
    
    static func random(
        minLength: Int = 5,
        maxLength: Int = 50,
        characters: String = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    ) -> String {
        guard minLength > 0, maxLength >= minLength else {
            return ""
        }
        let length = Int.random(in: minLength...maxLength)
        let randomCharacters = (0..<length).map { _ in
            characters.randomElement() ?? "a" // fallback
        }
        return String(randomCharacters)
    }
}

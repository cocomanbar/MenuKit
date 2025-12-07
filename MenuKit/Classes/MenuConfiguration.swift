//
//  MenuConfiguration.swift
//  DropMenuKit
//
//  Created by tanxl on 2025/12/5.
//

import Foundation

public struct MenuConfiguration {
    public static let automaticDimension: CGFloat = -1
    
    public var cornerRadius: CGFloat = 12
    public var shadowColor: UIColor = .black
    public var shadowOpacity: Float = 0.15
    public var shadowOffset: CGSize = CGSize(width: 0, height: 2)
    public var shadowRadius: CGFloat = 8
    public var backgroundColor: UIColor = .white
    public var preferredWidth: CGFloat = 200
    public var maxHeight: CGFloat = Self.automaticDimension
    public var itemHeight: CGFloat = Self.automaticDimension
    public var itemSpacing: CGFloat = 0
    public var marginInsets: UIEdgeInsets = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
    public var contentInsets: UIEdgeInsets = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
    public var animationDuration: TimeInterval = 0.25
    
    public init() {}
}

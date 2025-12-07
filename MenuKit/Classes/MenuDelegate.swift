//
//  MenuDelegate.swift
//  DropMenuKit
//
//  Created by tanxl on 2025/12/5.
//

import Foundation

public protocol MenuDelegate: AnyObject {
    func menu(_ menu: MenuViewController, didSelectItemAt index: Int)
}

public extension MenuDelegate {
    func menu(_ menu: MenuViewController, didSelectItemAt index: Int) {}
}

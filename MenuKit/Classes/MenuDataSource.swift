//
//  MenuDataSource.swift
//  DropMenuKit
//
//  Created by tanxl on 2025/12/5.
//

import Foundation

public protocol MenuDataSource: AnyObject {
    func numberOfItems(in menu: MenuViewController) -> Int
    func menu(_ menu: MenuViewController, viewForItemAt index: Int) -> UIView
    func menu(_ menu: MenuViewController, heightForItemAt index: Int) -> CGFloat
}

public extension MenuDataSource {
    func menu(_ menu: MenuViewController, heightForItemAt index: Int) -> CGFloat {
        MenuConfiguration.automaticDimension
    }
}

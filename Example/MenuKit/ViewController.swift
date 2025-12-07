//
//  ViewController.swift
//  MenuKit
//
//  Created by tanxl on 12/05/2025.
//  Copyright (c) 2025 tanxl. All rights reserved.
//

import UIKit
import MenuKit
import SnapKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
        navigationItem.title = "MenuKit"
        view.backgroundColor = .systemBackground
    }
    
    @IBAction func onTopLeft(_ sender: UIButton) {
        showMenu(sender)
    }
    
    @IBAction func onTopRight(_ sender: UIButton) {
        showMenu(sender)
    }
    
    @IBAction func onCenter(_ sender: UIButton) {
        showMenu(sender)
    }
    
    @IBAction func onBottomLeft(_ sender: UIButton) {
        showMenu(sender)
    }
    
    @IBAction func onBottomRight(_ sender: UIButton) {
        showMenu(sender)
    }
    
    private func showMenu(_ sourceButton: UIButton) {
        
        let sourceRect = sourceButton.convert(sourceButton.bounds, to: view)
        let position = MenuPosition.auto(sourceRect: sourceRect, offset: 8)
        
        let menu = MenuViewController(position: position, dataSouce: self, delegate: self)
        
        var config = MenuConfiguration()
        config.cornerRadius = 12
        config.itemSpacing = 5
        config.contentInsets = .init(top: 8, left: 16, bottom: 8, right: 16)
        config.maxHeight = MenuConfiguration.automaticDimension
        config.itemHeight = MenuConfiguration.automaticDimension
        menu.configuration = config
        
        present(menu, animated: true)
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

}

extension ViewController: MenuDataSource, MenuDelegate {
    
    func numberOfItems(in menu: MenuKit.MenuViewController) -> Int {
        5
    }
    
    func menu(_ menu: MenuKit.MenuViewController, viewForItemAt index: Int) -> UIView {
        let view = UIView()
        view.backgroundColor = UIColor.random
        let label = UILabel()
        label.numberOfLines = 0
        label.text = String.random()
        label.textAlignment = .center
        label.lineBreakMode = .byWordWrapping
        view.addSubview(label)
        label.snp.makeConstraints { make in
            make.left.right.equalToSuperview()
            make.top.equalToSuperview().offset(10)
            make.bottom.equalToSuperview().offset(-10)
        }
        return view
    }
    
    func menu(_ menu: MenuViewController, heightForItemAt index: Int) -> CGFloat {
//        if index == 0 || index == 1 || index == 2 {
            MenuConfiguration.automaticDimension
//        } else {
//            90
//        }
    }
    
    func menu(_ menu: MenuKit.MenuViewController, didSelectItemAt index: Int) {
        debugPrint("index \(index) tapped")
    }
}

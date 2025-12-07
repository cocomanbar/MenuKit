//
//  MenuContentView.swift
//  MenuKit
//
//  Created by tanxl on 2025/12/5.
//

import UIKit

class MenuContentView: UIView {
    
    init(with itemView: UIView) {
        super.init(frame: .zero)
        addSubview(itemView)
        
        translatesAutoresizingMaskIntoConstraints = false
        itemView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            itemView.leadingAnchor.constraint(equalTo: leadingAnchor),
            itemView.trailingAnchor.constraint(equalTo: trailingAnchor),
            itemView.topAnchor.constraint(equalTo: topAnchor),
            itemView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

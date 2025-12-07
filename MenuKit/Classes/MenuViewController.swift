//
//  MenuViewController.swift
//  DropMenuKit
//
//  Created by tanxl on 2025/12/5.
//

import UIKit

public class MenuViewController: UIViewController {
    
    public var configuration = MenuConfiguration()
    
    private var position: MenuPosition
    private var dataSouce: MenuDataSource
    private var delegate: MenuDelegate?
    
    private lazy var containerView = UIView()
    private lazy var scrollView = UIScrollView()
    private lazy var stackView = UIStackView()
    
    // MARK: - Initialization
    public init(position: MenuPosition, dataSouce: MenuDataSource, delegate: MenuDelegate? = nil) {
        self.position = position
        self.delegate = delegate
        self.dataSouce = dataSouce
        
        super.init(nibName: nil, bundle: nil)
        modalPresentationStyle = .custom
        transitioningDelegate = self
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Lifecycle
    public override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
        setupGestureRecognizers()
        loadMenuItems()
    }
    
    // MARK: - Setup
    private func setupViews() {
        view.backgroundColor = .clear
        
        // Container view with shadow
        containerView.backgroundColor = configuration.backgroundColor
        containerView.layer.cornerRadius = configuration.cornerRadius
        containerView.layer.shadowColor = configuration.shadowColor.cgColor
        containerView.layer.shadowOpacity = configuration.shadowOpacity
        containerView.layer.shadowOffset = configuration.shadowOffset
        containerView.layer.shadowRadius = configuration.shadowRadius
        containerView.layer.masksToBounds = true
        view.addSubview(containerView)
        
        // ScrollView
        scrollView.showsVerticalScrollIndicator = false
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.bounces = true
        containerView.addSubview(scrollView)
        
        // StackView
        stackView.axis = .vertical
        stackView.spacing = configuration.itemSpacing
        stackView.distribution = .fillProportionally
        stackView.alignment = .fill
        scrollView.addSubview(stackView)
    }
    
    private func setupGestureRecognizers() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleBackgroundTap(_:)))
        tapGesture.delegate = self
        view.addGestureRecognizer(tapGesture)
    }
    
    private func loadMenuItems() {
        let count = dataSouce.numberOfItems(in: self)
        for index in 0..<count {
            let itemView = dataSouce.menu(self, viewForItemAt: index)
            let itemHeight = dataSouce.menu(self, heightForItemAt: index)
            let contentView = MenuContentView(with: itemView)
            contentView.translatesAutoresizingMaskIntoConstraints = false
            
            if itemHeight == MenuConfiguration.automaticDimension {
                if configuration.itemHeight == MenuConfiguration.automaticDimension {
                    itemView.layoutIfNeeded()
                    let contentHeight = itemView.systemLayoutSizeFitting(
                        CGSize(width: configuration.preferredWidth, height: UIView.layoutFittingCompressedSize.height), withHorizontalFittingPriority: .required, verticalFittingPriority: .fittingSizeLevel
                    ).height
                    contentView.heightAnchor.constraint(equalToConstant: contentHeight).isActive = true
                } else {
                    contentView.heightAnchor.constraint(equalToConstant: configuration.itemHeight).isActive = true
                }
            } else {
                contentView.heightAnchor.constraint(equalToConstant: itemHeight).isActive = true
            }
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleItemTap(_:)))
            contentView.addGestureRecognizer(tapGesture)
            contentView.isUserInteractionEnabled = true
            stackView.addArrangedSubview(contentView)
            contentView.tag = 1000 + index
        }
    }
    
    // MARK: - Layout
    public override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        layoutMenuViews()
    }
    
    private func layoutMenuViews() {
        stackView.layoutIfNeeded()
        let contentHeight = stackView.systemLayoutSizeFitting(
            CGSize(width: configuration.preferredWidth, height: UIView.layoutFittingCompressedSize.height), withHorizontalFittingPriority: .required, verticalFittingPriority: .fittingSizeLevel
        ).height
        
        var finalHeight = contentHeight + configuration.contentInsets.top + configuration.contentInsets.bottom;
        if configuration.maxHeight != MenuConfiguration.automaticDimension {
            finalHeight = min(finalHeight, configuration.maxHeight)
        }
        
        let menuFrame = calculateMenuFrame(height: finalHeight)
        containerView.frame = menuFrame
        
        // Layout scrollView
        scrollView.frame = CGRect(
            x: configuration.contentInsets.left,
            y: configuration.contentInsets.top,
            width: menuFrame.width - configuration.contentInsets.left - configuration.contentInsets.right,
            height: menuFrame.height - configuration.contentInsets.top - configuration.contentInsets.bottom
        )
        
        // Layout stackView
        stackView.frame = CGRect(
            x: 0,
            y: 0,
            width: scrollView.bounds.width,
            height: contentHeight
        )
        
        scrollView.contentSize = stackView.bounds.size
    }
    
    private func calculateMenuFrame(height: CGFloat) -> CGRect {
        let safeAreaInsets = view.safeAreaInsets
        let marginInsets = configuration.marginInsets
        let screenBounds = view.bounds
        let preferredWidth = configuration.preferredWidth
        
        var newPosition: MenuPosition = position
        switch position {
        case let .auto(sourceRect, offset):
            let screenPosition = sourceRect.screenCornerPosition()
            switch screenPosition {
            case .topLeft:
                newPosition = .below(sourceRect: sourceRect, offset: offset)
            case .topRight:
                newPosition = .below(sourceRect: sourceRect, offset: offset)
            case .bottomLeft:
                newPosition = .above(sourceRect: sourceRect, offset: offset)
            case .bottomRight:
                newPosition = .above(sourceRect: sourceRect, offset: offset)
            default:
                break
            }
        default:
            break
        }
        
        position = newPosition
        switch position {
        case .below(let sourceRect, let offset):
            let x = max(safeAreaInsets.left + marginInsets.left,
                        min(sourceRect.midX - preferredWidth / 2, screenBounds.width - preferredWidth - safeAreaInsets.right - marginInsets.right))
            let y = sourceRect.maxY + offset
            return CGRect(x: x, y: y, width: preferredWidth, height: height)
            
        case .above(let sourceRect, let offset):
            let x = max(safeAreaInsets.left + marginInsets.left,
                        min(sourceRect.midX - preferredWidth / 2, screenBounds.width - preferredWidth - safeAreaInsets.right - marginInsets.right))
            let y = sourceRect.minY - offset - height
            return CGRect(x: x, y: y, width: preferredWidth, height: height)
        default:
            return .zero
        }
    }
    
    // MARK: - Actions
    @objc private func handleBackgroundTap(_ gesture: UITapGestureRecognizer) {
        let location = gesture.location(in: view)
        if !containerView.frame.contains(location) {
            dismiss(animated: true)
        }
    }
    
    @objc private func handleItemTap(_ gesture: UITapGestureRecognizer) {
        guard let itemView = gesture.view else { return }
        let index = itemView.tag - 1000
        
        delegate?.menu(self, didSelectItemAt: index)
        dismiss(animated: true)
    }
}

extension MenuViewController: UIGestureRecognizerDelegate {
    public func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch) -> Bool {
        let location = touch.location(in: view)
        return !containerView.frame.contains(location)
    }
}

extension MenuViewController: UIViewControllerTransitioningDelegate {
    public func presentationController(forPresented presented: UIViewController,
                                presenting: UIViewController?,
                                source: UIViewController) -> UIPresentationController? {
        return MenuPresentationController(presentedViewController: presented,
                                             presenting: presenting,
                                             configuration: configuration)
    }
    
    public func animationController(forPresented presented: UIViewController,
                             presenting: UIViewController,
                             source: UIViewController) -> UIViewControllerAnimatedTransitioning? {
        return MenuAnimator(isPresenting: true, duration: configuration.animationDuration)
    }
    
    public func animationController(forDismissed dismissed: UIViewController) -> UIViewControllerAnimatedTransitioning? {
        return MenuAnimator(isPresenting: false, duration: configuration.animationDuration)
    }
}

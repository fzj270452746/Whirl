//
//  NebulousButton.swift
//  Whirl
//
//  Created by Zhao on 2025/11/14.
//

import UIKit

class NebulousButton: UIButton {
    
    enum ButtonStyle {
        case primary
        case secondary
        case tertiary
    }
    
    var buttonStyle: ButtonStyle = .primary {
        didSet {
            configureAppearance()
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupButton()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupButton()
    }
    
    convenience init(title: String, style: ButtonStyle = .primary) {
        self.init(frame: .zero)
        setTitle(title, for: .normal)
        buttonStyle = style
        configureAppearance()
    }
    
    func setupButton() {
        translatesAutoresizingMaskIntoConstraints = false
        titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        layer.cornerRadius = 12
        layer.masksToBounds = false
        
        addTarget(self, action: #selector(buttonPressed), for: .touchDown)
        addTarget(self, action: #selector(buttonReleased), for: [.touchUpInside, .touchUpOutside, .touchCancel])
    }
    
    func configureAppearance() {
        switch buttonStyle {
        case .primary:
            backgroundColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 0.9)
            setTitleColor(.white, for: .normal)
            layer.shadowColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 1.0).cgColor
            layer.shadowOffset = CGSize(width: 0, height: 4)
            layer.shadowRadius = 8
            layer.shadowOpacity = 0.5
            
        case .secondary:
            backgroundColor = UIColor(red: 0.3, green: 0.6, blue: 0.3, alpha: 0.9)
            setTitleColor(.white, for: .normal)
            layer.shadowColor = UIColor(red: 0.3, green: 0.6, blue: 0.3, alpha: 1.0).cgColor
            layer.shadowOffset = CGSize(width: 0, height: 4)
            layer.shadowRadius = 8
            layer.shadowOpacity = 0.5
            
        case .tertiary:
            backgroundColor = UIColor(white: 1.0, alpha: 0.2)
            setTitleColor(.white, for: .normal)
            layer.borderWidth = 2
            layer.borderColor = UIColor.white.cgColor
            layer.shadowColor = UIColor.white.cgColor
            layer.shadowOffset = CGSize(width: 0, height: 2)
            layer.shadowRadius = 6
            layer.shadowOpacity = 0.3
        }
    }
    
    @objc func buttonPressed() {
        zenithBounceAnimation()
    }
    
    @objc func buttonReleased() {
        UIView.animate(withDuration: 0.1) {
            self.transform = .identity
        }
    }
}


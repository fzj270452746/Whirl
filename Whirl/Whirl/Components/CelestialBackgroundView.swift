//
//  CelestialBackgroundView.swift
//  Whirl
//
//  Created by Zhao on 2025/11/14.
//

import UIKit

class CelestialBackgroundView: UIView {
    
    let backgroundImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(named: "imageWhirl")
        return imageView
    }()
    
    let overlayView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(white: 0, alpha: 0.3)
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupViews()
    }
    
    func setupViews() {
        addSubview(backgroundImageView)
        addSubview(overlayView)
        
        backgroundImageView.zenithAnchorToSuperview()
        overlayView.zenithAnchorToSuperview()
    }
}


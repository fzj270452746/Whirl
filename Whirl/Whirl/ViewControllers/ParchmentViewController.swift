//
//  ParchmentViewController.swift
//  Whirl
//
//  Created by Zhao on 2025/11/14.
//

import UIKit

class ParchmentViewController: UIViewController {
    
    let backgroundView = CelestialBackgroundView()
    let backButton = EtherealBackButton()
    
    let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Game Instructions"
        label.font = UIFont.systemFont(ofSize: 26, weight: .bold)
        label.textColor = .white
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        label.layer.shadowColor = UIColor.black.cgColor
        label.layer.shadowOffset = CGSize(width: 0, height: 2)
        label.layer.shadowRadius = 4
        label.layer.shadowOpacity = 0.5
        return label
    }()
    
    lazy var scrollView: UIScrollView = {
        let scroll = UIScrollView()
        scroll.translatesAutoresizingMaskIntoConstraints = false
        scroll.showsVerticalScrollIndicator = true
        scroll.alwaysBounceVertical = true
        return scroll
    }()
    
    let contentStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 25
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
        setupConstraints()
        setupInstructions()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupViews() {
        view.addSubview(backgroundView)
        view.addSubview(backButton)
        view.addSubview(titleLabel)
        view.addSubview(scrollView)
        scrollView.addSubview(contentStackView)
        
        backButton.addTarget(self, action: #selector(backAction), for: .touchUpInside)
    }
    
    func setupConstraints() {
        backgroundView.zenithAnchorToSuperview()
        
        let isPad = UIDevice.current.userInterfaceIdiom == .pad
        let horizontalPadding: CGFloat = isPad ? 120 : 30
        
        NSLayoutConstraint.activate([
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            scrollView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 30),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: horizontalPadding),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -horizontalPadding),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            
            contentStackView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentStackView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentStackView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentStackView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentStackView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
    }
    
    func setupInstructions() {
        let modes = [
            InstructionData(
                title: "🎮 Enigma Mode",
                description: "Find the one tile that is different from all the others.",
                rules: [
                    "• All tiles are randomly rotated to increase difficulty",
                    "• Each tile has a unique rotation angle",
                    "• Tap the tile that doesn't match the others",
                    "• Wrong answer ends the game",
                    "• Earn 10 points for each correct answer"
                ]
            ),
            InstructionData(
                title: "🔍 Concordant Mode",
                description: "A target tile appears at the top. Find the matching tile from the rotated pool below.",
                rules: [
                    "• Look at the target tile shown at the top",
                    "• All tiles in the pool are randomly rotated",
                    "• Find and tap the exact same tile",
                    "• Wrong answer ends the game",
                    "• Earn 10 points for each correct match"
                ]
            ),
            InstructionData(
                title: "✨ Quintessence Mode",
                description: "A target tile appears at the top. Find all tiles with the same value from the rotated pool below.",
                rules: [
                    "• Look at the target tile shown at the top",
                    "• Find all tiles with the same numeric value",
                    "• Tiles may look different but share the same value",
                    "• Tap all matching tiles to complete the round",
                    "• Wrong answer ends the game",
                    "• Earn 5 points for each correct tile"
                ]
            )
        ]
        
        for instructionData in modes {
            let card = createInstructionCard(with: instructionData)
            contentStackView.addArrangedSubview(card)
        }
        
        let tipsCard = createTipsCard()
        contentStackView.addArrangedSubview(tipsCard)
    }
    
    func createInstructionCard(with data: InstructionData) -> UIView {
        let cardView = UIView()
        cardView.backgroundColor = UIColor(white: 1.0, alpha: 0.15)
        cardView.layer.cornerRadius = 16
        cardView.layer.borderWidth = 1.5
        cardView.layer.borderColor = UIColor.white.withAlphaComponent(0.3).cgColor
        cardView.translatesAutoresizingMaskIntoConstraints = false
        
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 12
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        let titleLabel = UILabel()
        titleLabel.text = data.title
        titleLabel.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        titleLabel.textColor = .white
        titleLabel.numberOfLines = 0
        
        let descLabel = UILabel()
        descLabel.text = data.description
        descLabel.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        descLabel.textColor = UIColor.white.withAlphaComponent(0.9)
        descLabel.numberOfLines = 0
        
        let rulesLabel = UILabel()
        rulesLabel.text = data.rules.joined(separator: "\n")
        rulesLabel.font = UIFont.systemFont(ofSize: 15, weight: .regular)
        rulesLabel.textColor = UIColor.white.withAlphaComponent(0.8)
        rulesLabel.numberOfLines = 0
        
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(descLabel)
        stackView.addArrangedSubview(rulesLabel)
        
        cardView.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 20),
            stackView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),
            stackView.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -20)
        ])
        
        return cardView
    }
    
    func createTipsCard() -> UIView {
        let cardView = UIView()
        cardView.backgroundColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 0.3)
        cardView.layer.cornerRadius = 16
        cardView.layer.borderWidth = 1.5
        cardView.layer.borderColor = UIColor(red: 0.2, green: 0.4, blue: 0.8, alpha: 0.6).cgColor
        cardView.translatesAutoresizingMaskIntoConstraints = false
        
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 10
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        let titleLabel = UILabel()
        titleLabel.text = "💡 Pro Tips"
        titleLabel.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        titleLabel.textColor = .white
        
        let tipsText = """
        • Take your time to observe the rotated tiles carefully
        • Look for distinctive patterns and symbols
        • The rotation makes it challenging, but the tiles remain identifiable
        • Practice improves your recognition speed
        • Check your game records to track your progress
        """
        
        let tipsLabel = UILabel()
        tipsLabel.text = tipsText
        tipsLabel.font = UIFont.systemFont(ofSize: 15, weight: .regular)
        tipsLabel.textColor = UIColor.white.withAlphaComponent(0.9)
        tipsLabel.numberOfLines = 0
        
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(tipsLabel)
        
        cardView.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 20),
            stackView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),
            stackView.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -20)
        ])
        
        return cardView
    }
    
    @objc func backAction() {
        navigationController?.popViewController(animated: true)
    }
}

struct InstructionData {
    var title: String
    var description: String
    var rules: [String]
}


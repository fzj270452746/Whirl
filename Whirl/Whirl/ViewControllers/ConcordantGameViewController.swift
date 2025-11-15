//
//  ConcordantGameViewController.swift
//  Whirl
//
//  Created by Zhao on 2025/11/14.
//

import UIKit

class ConcordantGameViewController: UIViewController {
    
    let backgroundView = CelestialBackgroundView()
    let backButton = EtherealBackButton()
    
    var currentScore = 0
    var startTime = Date()
    var targetTile: WhirlMJModel?
    var tilesData: [TileData] = []
    var correctAnswer: Int = 0
    
    var roundStartTime: Date?
    var roundTimer: Timer?
    var currentRoundTime: TimeInterval = 0
    
    let scoreLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        label.textColor = .white
        label.translatesAutoresizingMaskIntoConstraints = false
        label.layer.shadowColor = UIColor.black.cgColor
        label.layer.shadowOffset = CGSize(width: 0, height: 2)
        label.layer.shadowRadius = 4
        label.layer.shadowOpacity = 0.5
        return label
    }()
    
    let timerLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        label.textColor = UIColor(red: 1.0, green: 0.84, blue: 0.0, alpha: 1.0)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        label.layer.shadowColor = UIColor.black.cgColor
        label.layer.shadowOffset = CGSize(width: 0, height: 2)
        label.layer.shadowRadius = 4
        label.layer.shadowOpacity = 0.5
        return label
    }()
    
    let instructionLabel: UILabel = {
        let label = UILabel()
        label.text = "Find the Matching Tile"
        label.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        label.textColor = .white
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        label.layer.shadowColor = UIColor.black.cgColor
        label.layer.shadowOffset = CGSize(width: 0, height: 2)
        label.layer.shadowRadius = 4
        label.layer.shadowOpacity = 0.5
        return label
    }()
    
    let targetTileView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.backgroundColor = UIColor(white: 1.0, alpha: 0.2)
        imageView.layer.cornerRadius = 12
        imageView.layer.borderWidth = 3
        imageView.layer.borderColor = UIColor.white.cgColor
        imageView.layer.shadowColor = UIColor.white.cgColor
        imageView.layer.shadowOffset = CGSize(width: 0, height: 4)
        imageView.layer.shadowRadius = 8
        imageView.layer.shadowOpacity = 0.6
        return imageView
    }()
    
    let tilesContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    var tileButtons: [UIButton] = []
    
    struct TileData {
        var model: WhirlMJModel
        var rotationAngle: CGFloat
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
        setupConstraints()
        updateScore()
        generateNewRound()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupViews() {
        view.addSubview(backgroundView)
        view.addSubview(backButton)
        view.addSubview(scoreLabel)
        view.addSubview(timerLabel)
        view.addSubview(instructionLabel)
        view.addSubview(targetTileView)
        view.addSubview(tilesContainerView)
        
        backButton.addTarget(self, action: #selector(backAction), for: .touchUpInside)
    }
    
    func setupConstraints() {
        backgroundView.zenithAnchorToSuperview()
        
        let isPad = UIDevice.current.userInterfaceIdiom == .pad
        let targetSize: CGFloat = isPad ? 120 : 100
        
        NSLayoutConstraint.activate([
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            
            scoreLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            scoreLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            timerLabel.topAnchor.constraint(equalTo: scoreLabel.bottomAnchor, constant: 8),
            timerLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            instructionLabel.topAnchor.constraint(equalTo: timerLabel.bottomAnchor, constant: 20),
            instructionLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            targetTileView.topAnchor.constraint(equalTo: instructionLabel.bottomAnchor, constant: 20),
            targetTileView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            targetTileView.widthAnchor.constraint(equalToConstant: targetSize),
            targetTileView.heightAnchor.constraint(equalToConstant: targetSize),
            
            tilesContainerView.topAnchor.constraint(equalTo: targetTileView.bottomAnchor, constant: 40),
            tilesContainerView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            tilesContainerView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: isPad ? 0.7 : 0.9),
            tilesContainerView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20)
        ])
    }
    
    func generateNewRound() {
        tileButtons.forEach { $0.removeFromSuperview() }
        tileButtons.removeAll()
        tilesData.removeAll()
        
        // 重置目标麻将的透明度
        targetTileView.alpha = 1.0
        
        // 重置并启动计时器
        startRoundTimer()
        
        targetTile = WhirlDataSource.shared.getRandomTile()
        targetTileView.image = targetTile?.whirPicture
        
        targetTileView.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
        UIView.animate(withDuration: 0.5, delay: 0, usingSpringWithDamping: 0.6, initialSpringVelocity: 0.5, options: .curveEaseOut) {
            self.targetTileView.transform = .identity
        }
        
        let allTiles = WhirlDataSource.shared.allMahjongTiles
        let otherTiles = allTiles.filter { $0.whirPicture != targetTile?.whirPicture }
        
        let numberOfTiles = Int.random(in: 8...12)
        correctAnswer = Int.random(in: 0..<numberOfTiles)
        
        var selectedTiles = otherTiles.shuffled().prefix(numberOfTiles - 1)
        
        for (index, tile) in selectedTiles.enumerated() {
            if index == correctAnswer {
                let angle = CGFloat.random(in: 0...CGFloat.pi * 2)
                tilesData.append(TileData(model: targetTile!, rotationAngle: angle))
            }
            let angle = CGFloat.random(in: 0...CGFloat.pi * 2)
            tilesData.append(TileData(model: tile, rotationAngle: angle))
        }
        
        if tilesData.count == numberOfTiles - 1 {
            let angle = CGFloat.random(in: 0...CGFloat.pi * 2)
            tilesData.insert(TileData(model: targetTile!, rotationAngle: angle), at: correctAnswer)
        }
        
        createTileButtons()
    }
    
    func startRoundTimer() {
        roundTimer?.invalidate()
        roundStartTime = Date()
        currentRoundTime = 0
        updateTimerLabel()
        
        roundTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            self?.updateRoundTime()
        }
    }
    
    func stopRoundTimer() {
        roundTimer?.invalidate()
        roundTimer = nil
    }
    
    func updateRoundTime() {
        guard let startTime = roundStartTime else { return }
        currentRoundTime = Date().timeIntervalSince(startTime)
        updateTimerLabel()
    }
    
    func updateTimerLabel() {
        let timeString = String(format: "%.1f s", currentRoundTime)
        timerLabel.text = "⏱ \(timeString)"
    }
    
    func createTileButtons() {
        let isPad = UIDevice.current.userInterfaceIdiom == .pad
        let columns = isPad ? 4 : 3
        let rows = Int(ceil(Double(tilesData.count) / Double(columns)))
        
        let containerWidth = tilesContainerView.bounds.width > 0 ? tilesContainerView.bounds.width : (isPad ? view.bounds.width * 0.7 : view.bounds.width * 0.9)
        let availableHeight = tilesContainerView.bounds.height > 0 ? tilesContainerView.bounds.height : 300
        
        let spacing: CGFloat = isPad ? 15 : 10
        let buttonWidth = (containerWidth - spacing * CGFloat(columns + 1)) / CGFloat(columns)
        let buttonHeight = min((availableHeight - spacing * CGFloat(rows + 1)) / CGFloat(rows), buttonWidth)
        
        for (index, tileData) in tilesData.enumerated() {
            let row = index / columns
            let col = index % columns
            
            let button = UIButton(type: .custom)
            button.translatesAutoresizingMaskIntoConstraints = false
            button.setImage(tileData.model.whirPicture, for: .normal)
            button.imageView?.contentMode = .scaleAspectFit
            button.backgroundColor = UIColor(white: 1.0, alpha: 0.15)
            button.layer.cornerRadius = 8
            button.layer.borderWidth = 2
            button.layer.borderColor = UIColor.white.withAlphaComponent(0.3).cgColor
            button.tag = index
            button.addTarget(self, action: #selector(tileSelected(_:)), for: .touchUpInside)
            
            tilesContainerView.addSubview(button)
            
            let xPos = spacing + CGFloat(col) * (buttonWidth + spacing)
            let yPos = spacing + CGFloat(row) * (buttonHeight + spacing)
            
            NSLayoutConstraint.activate([
                button.leadingAnchor.constraint(equalTo: tilesContainerView.leadingAnchor, constant: xPos),
                button.topAnchor.constraint(equalTo: tilesContainerView.topAnchor, constant: yPos),
                button.widthAnchor.constraint(equalToConstant: buttonWidth),
                button.heightAnchor.constraint(equalToConstant: buttonHeight)
            ])
            
            button.alpha = 0
            button.transform = CGAffineTransform(rotationAngle: tileData.rotationAngle).scaledBy(x: 0.3, y: 0.3)
            
            UIView.animate(withDuration: 0.5, delay: Double(index) * 0.04, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5, options: .curveEaseOut) {
                button.alpha = 1
                button.transform = CGAffineTransform(rotationAngle: tileData.rotationAngle)
            }
            
            tileButtons.append(button)
        }
    }
    
    @objc func tileSelected(_ sender: UIButton) {
        let index = sender.tag
        let selectedTile = tilesData[index]
        
        if selectedTile.model.whirPicture == targetTile?.whirPicture {
            stopRoundTimer()
            
            currentScore += 10
            updateScore()
            
            sender.zenithBounceAnimation()
            
            UIView.animate(withDuration: 0.3, animations: {
                self.tileButtons.forEach { $0.alpha = 0.3 }
                self.targetTileView.alpha = 0.3
            }) { _ in
                self.generateNewRound()
            }
        } else {
            stopRoundTimer()
            showGameOver()
        }
    }
    
    func updateScore() {
        scoreLabel.text = "Score: \(currentScore)"
    }
    
    func showGameOver() {
        let duration = Date().timeIntervalSince(startTime)
        
        let record = VortexGameRecord(gameMode: "Concordant Mode", finalScore: currentScore, duration: duration)
        VortexRecordManager.shared.saveRecord(record)
        
        let alert = UIAlertController(title: "Game Over", message: "Your score: \(currentScore)", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Play Again", style: .default) { _ in
            self.currentScore = 0
            self.startTime = Date()
            self.updateScore()
            self.generateNewRound()
        })
        alert.addAction(UIAlertAction(title: "Main Menu", style: .cancel) { _ in
            self.navigationController?.popViewController(animated: true)
        })
        present(alert, animated: true)
    }
    
    @objc func backAction() {
        stopRoundTimer()
        navigationController?.popViewController(animated: true)
    }
    
    deinit {
        stopRoundTimer()
    }
}


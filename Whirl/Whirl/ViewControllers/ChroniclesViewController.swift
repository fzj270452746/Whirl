//
//  ChroniclesViewController.swift
//  Whirl
//
//  Created by Zhao on 2025/11/14.
//

import UIKit

class ChroniclesViewController: UIViewController {
    
    let backgroundView = CelestialBackgroundView()
    let backButton = EtherealBackButton()
    
    var gameRecords: [VortexGameRecord] = []
    
    let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Game Records"
        label.font = UIFont.systemFont(ofSize: 32, weight: .bold)
        label.textColor = .white
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        label.layer.shadowColor = UIColor.black.cgColor
        label.layer.shadowOffset = CGSize(width: 0, height: 2)
        label.layer.shadowRadius = 4
        label.layer.shadowOpacity = 0.5
        return label
    }()
    
    let emptyStateLabel: UILabel = {
        let label = UILabel()
        label.text = "No records yet.\nStart playing to create your chronicles!"
        label.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        label.textColor = UIColor.white.withAlphaComponent(0.7)
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        label.isHidden = true
        return label
    }()
    
    lazy var tableView: UITableView = {
        let table = UITableView(frame: .zero, style: .plain)
        table.backgroundColor = .clear
        table.separatorStyle = .none
        table.translatesAutoresizingMaskIntoConstraints = false
        table.delegate = self
        table.dataSource = self
        table.register(ChronicleCell.self, forCellReuseIdentifier: "ChronicleCell")
        return table
    }()
    
    let clearAllButton = NebulousButton(title: "Clear All Records", style: .tertiary)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
        setupConstraints()
        loadRecords()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
        loadRecords()
    }
    
    func setupViews() {
        view.addSubview(backgroundView)
        view.addSubview(backButton)
        view.addSubview(titleLabel)
        view.addSubview(tableView)
        view.addSubview(emptyStateLabel)
        view.addSubview(clearAllButton)
        
        backButton.addTarget(self, action: #selector(backAction), for: .touchUpInside)
        clearAllButton.addTarget(self, action: #selector(clearAllAction), for: .touchUpInside)
    }
    
    func setupConstraints() {
        backgroundView.zenithAnchorToSuperview()
        
        let isPad = UIDevice.current.userInterfaceIdiom == .pad
        
        NSLayoutConstraint.activate([
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            tableView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 30),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: isPad ? 100 : 20),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: isPad ? -100 : -20),
            tableView.bottomAnchor.constraint(equalTo: clearAllButton.topAnchor, constant: -20),
            
            emptyStateLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyStateLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            emptyStateLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            emptyStateLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40),
            
            clearAllButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            clearAllButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: isPad ? 200 : 40),
            clearAllButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: isPad ? -200 : -40),
            clearAllButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    func loadRecords() {
        gameRecords = VortexRecordManager.shared.fetchAllRecords()
        emptyStateLabel.isHidden = !gameRecords.isEmpty
        clearAllButton.isHidden = gameRecords.isEmpty
        tableView.reloadData()
    }
    
    @objc func backAction() {
        navigationController?.popViewController(animated: true)
    }
    
    @objc func clearAllAction() {
        let alert = UIAlertController(title: "Clear All Records", message: "Are you sure you want to delete all game records?", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Delete", style: .destructive) { _ in
            VortexRecordManager.shared.deleteAllRecords()
            self.loadRecords()
        })
        present(alert, animated: true)
    }
}

extension ChroniclesViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return gameRecords.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ChronicleCell", for: indexPath) as! ChronicleCell
        let record = gameRecords[indexPath.row]
        cell.configure(with: record)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            VortexRecordManager.shared.deleteRecord(at: indexPath.row)
            loadRecords()
        }
    }
    
    func tableView(_ tableView: UITableView, titleForDeleteConfirmationButtonForRowAt indexPath: IndexPath) -> String? {
        return "Delete"
    }
}

class ChronicleCell: UITableViewCell {
    
    let containerView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(white: 1.0, alpha: 0.15)
        view.layer.cornerRadius = 12
        view.layer.borderWidth = 1.5
        view.layer.borderColor = UIColor.white.withAlphaComponent(0.3).cgColor
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    let modeLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        label.textColor = .white
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    let scoreLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        label.textColor = UIColor(red: 1.0, green: 0.84, blue: 0.0, alpha: 1.0)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    let dateLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        label.textColor = UIColor.white.withAlphaComponent(0.7)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    let durationLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        label.textColor = UIColor.white.withAlphaComponent(0.7)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupCell()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupCell()
    }
    
    func setupCell() {
        backgroundColor = .clear
        selectionStyle = .none
        
        contentView.addSubview(containerView)
        containerView.addSubview(modeLabel)
        containerView.addSubview(scoreLabel)
        containerView.addSubview(dateLabel)
        containerView.addSubview(durationLabel)
        
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 5),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -5),
            
            modeLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 12),
            modeLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 15),
            
            scoreLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 12),
            scoreLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -15),
            
            dateLabel.topAnchor.constraint(equalTo: modeLabel.bottomAnchor, constant: 8),
            dateLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 15),
            
            durationLabel.topAnchor.constraint(equalTo: dateLabel.bottomAnchor, constant: 4),
            durationLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 15),
        ])
    }
    
    func configure(with record: VortexGameRecord) {
        modeLabel.text = record.gameMode
        scoreLabel.text = "⭐ \(record.finalScore)"
        
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        dateLabel.text = formatter.string(from: record.timestamp)
        
        let minutes = Int(record.duration) / 60
        let seconds = Int(record.duration) % 60
        durationLabel.text = "Duration: \(minutes)m \(seconds)s"
    }
}


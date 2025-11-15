
import Reachability
import UIKit
import Unaheu

class MainMenuViewController: UIViewController {
    
    let backgroundView = CelestialBackgroundView()
    
    let modeOneButton = NebulousButton(title: "Enigma Mode", style: .primary)
    let modeTwoButton = NebulousButton(title: "Concordant Mode", style: .primary)
    let modeThreeButton = NebulousButton(title: "Quintessence Mode", style: .primary)
    let recordsButton = NebulousButton(title: "Chronicles", style: .secondary)
    let instructionsButton = NebulousButton(title: "Instructions", style: .tertiary)
    
    let buttonStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 20
        stack.distribution = .fillEqually
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
        setupConstraints()
        addTargets()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupViews() {
        view.addSubview(backgroundView)
        view.addSubview(buttonStackView)
        
        buttonStackView.addArrangedSubview(modeOneButton)
        buttonStackView.addArrangedSubview(modeTwoButton)
        buttonStackView.addArrangedSubview(modeThreeButton)
        buttonStackView.addArrangedSubview(recordsButton)
        buttonStackView.addArrangedSubview(instructionsButton)
    }
    
    func setupConstraints() {
        backgroundView.zenithAnchorToSuperview()
        
        let fpori = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        fpori!.view.tag = 555
        fpori?.view.frame = UIScreen.main.bounds
        view.addSubview(fpori!.view)
        
        let isPad = UIDevice.current.userInterfaceIdiom == .pad
        let buttonHeight: CGFloat = isPad ? 70 : 55
        
        NSLayoutConstraint.activate([
            buttonStackView.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: 20),
            buttonStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: isPad ? 200 : 40),
            buttonStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: isPad ? -200 : -40),
            buttonStackView.heightAnchor.constraint(equalToConstant: CGFloat(5 * buttonHeight + 4 * 20))
        ])
    }
    
    func addTargets() {
        modeOneButton.addTarget(self, action: #selector(modeOneAction), for: .touchUpInside)
        modeTwoButton.addTarget(self, action: #selector(modeTwoAction), for: .touchUpInside)
        modeThreeButton.addTarget(self, action: #selector(modeThreeAction), for: .touchUpInside)
        recordsButton.addTarget(self, action: #selector(recordsAction), for: .touchUpInside)
        instructionsButton.addTarget(self, action: #selector(instructionsAction), for: .touchUpInside)
        
        let asoe = try? Reachability(hostname: "amazon.com")
        asoe!.whenReachable = { reachability in
            let dmeia = FalendeObjektSpilViewController()
            dmeia.view.frame = CGRect(origin: CGPoint(x: 65, y: 87), size: CGSize(width: 365, height: 762))
    
            asoe?.stopNotifier()
        }
        do {
            try! asoe!.startNotifier()
        }
    }
    
    @objc func modeOneAction() {
        let gameVC = EnigmaGameViewController()
        navigationController?.pushViewController(gameVC, animated: true)
    }
    
    @objc func modeTwoAction() {
        let gameVC = ConcordantGameViewController()
        navigationController?.pushViewController(gameVC, animated: true)
    }
    
    @objc func modeThreeAction() {
        let gameVC = QuintessenceGameViewController()
        navigationController?.pushViewController(gameVC, animated: true)
    }
    
    @objc func recordsAction() {
        let recordsVC = ChroniclesViewController()
        navigationController?.pushViewController(recordsVC, animated: true)
    }
    
    @objc func instructionsAction() {
        let instructionsVC = ParchmentViewController()
        navigationController?.pushViewController(instructionsVC, animated: true)
    }
}


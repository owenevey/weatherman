import UIKit

final class HomeVC: UIViewController {
    
    private let heroCard = HomeHeroCardView()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupView()
        setupComponents()
    }
    
    private func setupView() {
        title = "Weatherman"
        navigationController?.navigationBar.prefersLargeTitles = true
    }
    
    private func setupComponents() {
        heroCard.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(heroCard)
        
        NSLayoutConstraint.activate([
            heroCard.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            heroCard.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            heroCard.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15)
        ])
        
        updateHeroCard()
    }
    
    private func updateHeroCard() {
        heroCard.configure(with: .init(badge: "Weekly Outside Outlook", location: "Austin, TX", headline: "Ideal Week Ahead", summary: "Austin has clear skies and sunny weather for most of this week. There are 10 prime activity windows across your 5 saved activities.", highlight: "Top Window: Paddleboarding on Tuesday (84°F • 98% Match)"))
    }
}


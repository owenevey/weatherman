import UIKit

final class HomeVC: UIViewController {
    
    private enum Section {
        case hero
        case activities
    }
    
    private enum Item {
        case hero
        case activity
    }
    
    private static let activitiesHeaderKind = "activities-header-kind"

    // MARK: - UI Components

    private let heroCard = HomeHeroCardView()

    private let activitiesHeaderStack = UIStackView()
    private let activitiesLabel = UILabel()
    private let activitiesSpacer = UIView()
    private let activitiesCountContainer = PillView()
    private let activitiesCountLabel = UILabel()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        configureAppearance()
        setupHierarchy()
        setupConstraints()
        updateHeroCard()
        updateActivityCount()
    }

    // MARK: - Setup

    private func configureAppearance() {
        view.backgroundColor = .systemBackground
        title = "Weatherman"
        navigationController?.navigationBar.prefersLargeTitles = true

        heroCard.translatesAutoresizingMaskIntoConstraints = false

        activitiesLabel.text = "My Activities"
        activitiesLabel.applyDynamicFont(size: 18, weight: .bold, design: .rounded, textStyle: .headline)
        activitiesLabel.translatesAutoresizingMaskIntoConstraints = false

        activitiesCountLabel.applyDynamicFont(size: 12, weight: .bold, textStyle: .caption1)
        activitiesCountLabel.textColor = UIColor(resource: .skyAccent)
        activitiesCountLabel.translatesAutoresizingMaskIntoConstraints = false

        activitiesCountContainer.backgroundColor = UIColor(resource: .skyAccent).withAlphaComponent(0.18)

        activitiesSpacer.setContentHuggingPriority(.defaultLow, for: .horizontal)

        activitiesHeaderStack.axis = .horizontal
        activitiesHeaderStack.alignment = .center
        activitiesHeaderStack.distribution = .fill
        activitiesHeaderStack.translatesAutoresizingMaskIntoConstraints = false
    }

    private func setupHierarchy() {
        view.addSubview(heroCard)

        activitiesCountContainer.addSubview(activitiesCountLabel)

        activitiesHeaderStack.addArrangedSubview(activitiesLabel)
        activitiesHeaderStack.addArrangedSubview(activitiesSpacer)
        activitiesHeaderStack.addArrangedSubview(activitiesCountContainer)

        view.addSubview(activitiesHeaderStack)
    }

    private func setupConstraints() {
        let horizontalInset: CGFloat = 12

        NSLayoutConstraint.activate([
            heroCard.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            heroCard.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: horizontalInset),
            heroCard.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -horizontalInset),

            activitiesHeaderStack.topAnchor.constraint(equalTo: heroCard.bottomAnchor, constant: 24),
            activitiesHeaderStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: horizontalInset),
            activitiesHeaderStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -horizontalInset),

            activitiesCountLabel.topAnchor.constraint(equalTo: activitiesCountContainer.topAnchor, constant: 5),
            activitiesCountLabel.leadingAnchor.constraint(equalTo: activitiesCountContainer.leadingAnchor, constant: 10),
            activitiesCountLabel.trailingAnchor.constraint(equalTo: activitiesCountContainer.trailingAnchor, constant: -10),
            activitiesCountLabel.bottomAnchor.constraint(equalTo: activitiesCountContainer.bottomAnchor, constant: -5)
        ])
    }


    // MARK: - Content

    private func updateHeroCard() {
        heroCard.configure(with: .init(
            badge: "Weekly Outlook",
            location: "Austin, TX",
            headline: "Ideal Week Ahead",
            summary: "Austin has clear skies and sunny weather for most of this week. There are 10 prime activity windows across your 5 saved activities.",
            highlight: "Top Window: Paddleboarding on Tuesday"
        ))
    }
    
    private func updateActivityCount() {
        activitiesCountLabel.text = "5 activities"
    }
}

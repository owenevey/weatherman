import UIKit

final class HomeHeroCardView: UIView {
    
    struct Configuration {
        let badge: String
        let location: String
        let headline: String
        let summary: String
        let highlight: String
    }
    
    private let topRowStack = UIStackView()
    private let badgeContainer = PillView()
    private let badgeStack = UIStackView()
    private let badgeIcon = UIImageView()
    private let badgeLabel = UILabel()
    
    private let locationContainer = PillView()
    private let locationLabel = UILabel()
    
    private let headlineLabel = UILabel()
    private let summaryLabel = UILabel()
    private let copyStack = UIStackView()
    
    private let highlightContainer = UIView()
    private let highlightStack = UIStackView()
    private let highlightIcon = UIImageView()
    private let highlightLabel = UILabel()
    
    private let rootStack = UIStackView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
        setupHierarchy()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(with config: Configuration) {
        badgeLabel.text = config.badge
        locationLabel.text = config.location
        headlineLabel.text = config.headline
        summaryLabel.text = config.summary
        highlightLabel.text = config.highlight
    }
    
    private func setupView() {
        backgroundColor = UIColor(resource: .skyAccent)
        layer.cornerRadius = 24
        layer.cornerCurve = .continuous
        clipsToBounds = true
        
        badgeContainer.backgroundColor = UIColor.white.withAlphaComponent(0.18)
        badgeContainer.layer.cornerCurve = .continuous
        badgeContainer.clipsToBounds = true
        badgeContainer.translatesAutoresizingMaskIntoConstraints = false
        
        badgeLabel.applyDynamicFont(size: 12, weight: .bold, textStyle: .caption1)
        badgeLabel.textColor = .white
        badgeLabel.numberOfLines = 1
        badgeLabel.translatesAutoresizingMaskIntoConstraints = false
        
        badgeIcon.image = UIImage(systemName: "sparkles")?.withConfiguration(UIImage.SymbolConfiguration(font: badgeLabel.font))
        badgeIcon.tintColor = .white
        badgeIcon.contentMode = .scaleAspectFit
        badgeIcon.translatesAutoresizingMaskIntoConstraints = false
        
        badgeStack.axis = .horizontal
        badgeStack.spacing = 6
        badgeStack.alignment = .center
        badgeStack.translatesAutoresizingMaskIntoConstraints = false
        
        locationContainer.backgroundColor = UIColor.black.withAlphaComponent(0.18)
        locationContainer.layer.cornerCurve = .continuous
        locationContainer.clipsToBounds = true
        locationContainer.translatesAutoresizingMaskIntoConstraints = false
        
        locationLabel.applyDynamicFont(size: 12, weight: .bold, textStyle: .caption1)
        locationLabel.textColor = .white
        locationLabel.numberOfLines = 1
        locationLabel.translatesAutoresizingMaskIntoConstraints = false
        
        topRowStack.axis = .horizontal
        topRowStack.alignment = .center
        topRowStack.distribution = .equalSpacing
        topRowStack.translatesAutoresizingMaskIntoConstraints = false
        
        headlineLabel.applyDynamicFont(size: 24, weight: .bold, design: .rounded, textStyle: .title1)
        headlineLabel.textColor = .white
        headlineLabel.numberOfLines = 0
        
        summaryLabel.applyDynamicFont(size: 13, weight: .medium, textStyle: .footnote)
        summaryLabel.textColor = .white
        summaryLabel.numberOfLines = 0
        
        copyStack.axis = .vertical
        copyStack.spacing = 6
        copyStack.translatesAutoresizingMaskIntoConstraints = false
        
        highlightContainer.backgroundColor = UIColor.black.withAlphaComponent(0.18)
        highlightContainer.layer.cornerRadius = 12
        highlightContainer.layer.cornerCurve = .continuous
        highlightContainer.translatesAutoresizingMaskIntoConstraints = false
        
        highlightLabel.applyDynamicFont(size: 11, weight: .bold, textStyle: .caption1)
        highlightLabel.textColor = .white
        highlightLabel.numberOfLines = 0
        highlightLabel.translatesAutoresizingMaskIntoConstraints = false
        
        highlightIcon.image = UIImage(systemName: "lightbulb.fill")?.withConfiguration(UIImage.SymbolConfiguration(font: highlightLabel.font))
        highlightIcon.tintColor = .yellow
        highlightIcon.contentMode = .scaleAspectFit
        highlightIcon.translatesAutoresizingMaskIntoConstraints = false
        
        highlightStack.axis = .horizontal
        highlightStack.spacing = 6
        highlightStack.alignment = .center
        highlightStack.translatesAutoresizingMaskIntoConstraints = false
        
        rootStack.axis = .vertical
        rootStack.spacing = 14
        rootStack.translatesAutoresizingMaskIntoConstraints = false
    }
    
    private func setupHierarchy() {
        badgeStack.addArrangedSubview(badgeIcon)
        badgeStack.addArrangedSubview(badgeLabel)
        badgeContainer.addSubview(badgeStack)
        
        locationContainer.addSubview(locationLabel)
        
        topRowStack.addArrangedSubview(badgeContainer)
        topRowStack.addArrangedSubview(locationContainer)
        
        copyStack.addArrangedSubview(headlineLabel)
        copyStack.addArrangedSubview(summaryLabel)
        
        highlightStack.addArrangedSubview(highlightIcon)
        highlightStack.addArrangedSubview(highlightLabel)
        highlightContainer.addSubview(highlightStack)
        
        rootStack.addArrangedSubview(topRowStack)
        rootStack.addArrangedSubview(copyStack)
        rootStack.addArrangedSubview(highlightContainer)
        
        addSubview(rootStack)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            rootStack.topAnchor.constraint(equalTo: topAnchor, constant: 20),
            rootStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            rootStack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            rootStack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -20),
            
            badgeStack.topAnchor.constraint(equalTo: badgeContainer.topAnchor, constant: 5),
            badgeStack.leadingAnchor.constraint(equalTo: badgeContainer.leadingAnchor, constant: 10),
            badgeStack.trailingAnchor.constraint(equalTo: badgeContainer.trailingAnchor, constant: -10),
            badgeStack.bottomAnchor.constraint(equalTo: badgeContainer.bottomAnchor, constant: -5),
            
            locationLabel.topAnchor.constraint(equalTo: locationContainer.topAnchor, constant: 5),
            locationLabel.leadingAnchor.constraint(equalTo: locationContainer.leadingAnchor, constant: 10),
            locationLabel.trailingAnchor.constraint(equalTo: locationContainer.trailingAnchor, constant: -10),
            locationLabel.bottomAnchor.constraint(equalTo: locationContainer.bottomAnchor, constant: -5),
            
            highlightStack.topAnchor.constraint(equalTo: highlightContainer.topAnchor, constant: 8),
            highlightStack.leadingAnchor.constraint(equalTo: highlightContainer.leadingAnchor, constant: 12),
            highlightStack.trailingAnchor.constraint(equalTo: highlightContainer.trailingAnchor, constant: -12),
            highlightStack.bottomAnchor.constraint(equalTo: highlightContainer.bottomAnchor, constant: -8)
        ])
    }
    
}

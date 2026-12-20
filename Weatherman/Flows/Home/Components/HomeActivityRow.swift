import UIKit

final class HomeActivityRow: UIView {
    
    struct Configuration {
        let activity: Activity
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
        setupConstraints()
    }
    
    func configure(with configuration: Configuration) {
        let activity = configuration.activity

        // Configure your labels, icons, etc. here.
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupView() {
        backgroundColor = .magenta
        layer.cornerRadius = 12
        layer.cornerCurve = .continuous
        clipsToBounds = true
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: 100)
        ])
    }
}

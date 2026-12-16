import UIKit

extension UILabel {
    func applyDynamicFont(size: CGFloat, weight: UIFont.Weight = .regular, design: UIFontDescriptor.SystemDesign? = nil, textStyle: UIFont.TextStyle) {
        font = UIFont.dynamicSystemFont(size: size, weight: weight, design: design, textStyle: textStyle)
        adjustsFontForContentSizeCategory = true
    }
}

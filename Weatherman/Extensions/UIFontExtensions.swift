import UIKit

extension UIFont {
    static func dynamicSystemFont(size: CGFloat, weight: Weight = .regular, design: UIFontDescriptor.SystemDesign? = nil, textStyle: TextStyle) -> UIFont {
        var font = UIFont.systemFont(ofSize: size, weight: weight)

        if let design {
            let descriptor = font.fontDescriptor.withDesign(design)
            font = descriptor.map { UIFont(descriptor: $0, size: size) } ?? font
        }

        return UIFontMetrics(forTextStyle: textStyle).scaledFont(for: font)
    }
}

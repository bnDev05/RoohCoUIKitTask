//
//  FontManager.swift
//  TestApp
//
//  Created by Behruz Norov on 06/04/26.
//

import UIKit

enum FontManager: String {
    case regular = "NunitoSans-12ptExtraLight_Regular"
    case semiBold = "NunitoSans-12ptExtraLight_SemiBold"
    case light = "NunitoSans_10pt-Light"
    case bold = "NunitoSans-12ptExtraLight_Bold"
    case extraLight = "NunitoSans_10pt-ExtraLight"
    case medium = "NunitoSans-12ptExtraLight_Medium"

    func font(size: CGFloat) -> UIFont {
        return UIFont(name: self.rawValue, size: size) ?? UIFont.systemFont(ofSize: size)
    }
}

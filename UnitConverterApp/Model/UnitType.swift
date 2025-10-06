import SwiftUI
import Foundation

enum UnitType {
    // Her kategori için uygun birim listesi
    static func units(for category: UnitCategory) -> [String] {
        switch category {
        case .length:
            return ["Metre", "Kilometre", "Santimetre", "Milimetre", "İnç", "Fit"]
        case .weight:
            return ["Kilogram", "Gram", "Pound", "Ons"]
        case .temperature:
            return ["Celsius", "Fahrenheit", "Kelvin"]
        case .time:
            return ["Saniye", "Dakika", "Saat", "Gün"]
        case .currency:
            return ["TRY", "USD", "EUR"]
        case .speed:
            return ["m/s", "km/saat", "mil/saat"]
        }
    }
}

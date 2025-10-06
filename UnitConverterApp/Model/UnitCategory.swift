import SwiftUI
import Foundation

enum UnitCategory: String, CaseIterable, Identifiable, Codable {
    case length = "Uzunluk"
    case weight = "Ağırlık"
    case temperature = "Sıcaklık"
    case time = "Zaman"
    case currency = "Para Birimi"
    case speed = "Hız"
    
    var id: String { rawValue }
    
    var iconName: String {
        switch self {
        case .length: return "ruler"
        case .weight: return "scalemass"
        case .temperature: return "thermometer"
        case .time: return "clock"
        case .currency: return "dollarsign.circle"
        case .speed: return "speedometer"
        }
    }
}

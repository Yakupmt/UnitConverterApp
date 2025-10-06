import SwiftUI
import Foundation

struct AppSettings: Codable {
    var selectedTheme: String = "Light"
    var defaultCategory: UnitCategory = .length
}

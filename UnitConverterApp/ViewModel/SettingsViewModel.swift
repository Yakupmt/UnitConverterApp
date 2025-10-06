import SwiftUI
import Foundation
import Combine

final class SettingsViewModel: ObservableObject {
    @Published var settings: AppSettings
    private let manager = SettingsManager()
    
    init() {
        self.settings = manager.loadSettings()
    }
    
    func saveSettings() {
        manager.save(settings: settings)
    }
    
    // Tema değiştiğinde sistemin kullandığı renk şemasını belirlemek için helper
    var colorScheme: ColorScheme {
        settings.selectedTheme.lowercased() == "dark" ? .dark : .light
    }
}

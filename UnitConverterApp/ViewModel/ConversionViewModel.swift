import SwiftUI
import Foundation
import Combine        // ← bu satır çok önemli

final class ConversionViewModel: ObservableObject {
    @Published var inputValue: String = ""
    @Published var fromUnit: String = ""
    @Published var toUnit: String = ""
    @Published var resultValue: String = ""
    @Published var availableUnits: [String] = []
    
    private let manager = UnitConversionManager()
    
    func updateUnits(for category: UnitCategory) {
        availableUnits = UnitType.units(for: category)
        fromUnit = availableUnits.first ?? ""
        toUnit = availableUnits.count > 1 ? availableUnits[1] : ""
    }
    
    func convert(category: UnitCategory) {
        guard let value = Double(inputValue) else {
            resultValue = "Geçersiz değer"
            return
        }
        let result = manager.convert(value: value, from: fromUnit, to: toUnit, category: category)
        resultValue = String(format: "%.4f", result)
    }
}

import SwiftUI
import Foundation

struct UnitConversionManager {
    
    func convert(value: Double, from: String, to: String, category: UnitCategory) -> Double {
        switch category {
        case .length:
            return convertLength(value, from: from, to: to)
        case .weight:
            return convertWeight(value, from: from, to: to)
        case .temperature:
            return convertTemperature(value, from: from, to: to)
        case .time:
            return convertTime(value, from: from, to: to)
        case .currency:
            return convertCurrency(value, from: from, to: to)
        case .speed:
            return convertSpeed(value, from: from, to: to)
        }
    }
    
    // Uzunluk
    private func convertLength(_ value: Double, from: String, to: String) -> Double {
        let toMeter: [String: Double] = [
            "Metre": 1,
            "Kilometre": 1000,
            "Santimetre": 0.01,
            "Milimetre": 0.001,
            "İnç": 0.0254,
            "Fit": 0.3048
        ]
        guard let fromValue = toMeter[from], let toValue = toMeter[to] else { return 0 }
        return value * fromValue / toValue
    }
    
    // Ağırlık
    private func convertWeight(_ value: Double, from: String, to: String) -> Double {
        let toKg: [String: Double] = [
            "Kilogram": 1,
            "Gram": 0.001,
            "Pound": 0.453592,
            "Ons": 0.0283495
        ]
        guard let fromValue = toKg[from], let toValue = toKg[to] else { return 0 }
        return value * fromValue / toValue
    }
    
    // Sıcaklık
    private func convertTemperature(_ value: Double, from: String, to: String) -> Double {
        if from == to { return value }
        
        // Önce Celsius'a çevir
        var celsiusValue: Double
        switch from {
        case "Celsius": celsiusValue = value
        case "Fahrenheit": celsiusValue = (value - 32) * 5/9
        case "Kelvin": celsiusValue = value - 273.15
        default: celsiusValue = value
        }
        
        // Celsius'tan hedef birime
        switch to {
        case "Celsius": return celsiusValue
        case "Fahrenheit": return (celsiusValue * 9/5) + 32
        case "Kelvin": return celsiusValue + 273.15
        default: return celsiusValue
        }
    }
    
    // Zaman
    private func convertTime(_ value: Double, from: String, to: String) -> Double {
        let toSeconds: [String: Double] = [
            "Saniye": 1,
            "Dakika": 60,
            "Saat": 3600,
            "Gün": 86400
        ]
        guard let fromValue = toSeconds[from], let toValue = toSeconds[to] else { return 0 }
        return value * fromValue / toValue
    }
    
    // Para birimi (örnek sabit oranlar)
    private func convertCurrency(_ value: Double, from: String, to: String) -> Double {
        let rates: [String: Double] = [
            "TRY": 1,
            "USD": 42,
            "EUR": 49
        ]
        guard let fromRate = rates[from], let toRate = rates[to] else { return 0 }
        return value * fromRate / toRate
    }
    
    // Hız
    private func convertSpeed(_ value: Double, from: String, to: String) -> Double {
        let toMS: [String: Double] = [
            "m/s": 1,
            "km/saat": 0.277778,
            "mil/saat": 0.44704
        ]
        guard let fromValue = toMS[from], let toValue = toMS[to] else { return 0 }
        return value * fromValue / toValue
    }
}

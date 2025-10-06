//
//  UnitConverterAppApp.swift
//  UnitConverterApp
//
//  Created by yakup metin on 6.10.2025.
//

import SwiftUI

@main
struct UnitConverterApp: App {
    @StateObject private var unitConverterViewModel = UnitConverterViewModel()
    @StateObject private var settingsViewModel = SettingsViewModel()
    @StateObject private var conversionViewModel = ConversionViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(unitConverterViewModel)
                .environmentObject(settingsViewModel)
                .environmentObject(conversionViewModel)
        }
    }
}

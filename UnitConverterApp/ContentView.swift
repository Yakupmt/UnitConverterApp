import SwiftUI
struct ContentView: View {
    @StateObject private var mainVM = UnitConverterViewModel()
    @StateObject private var converterVM = ConversionViewModel()
    @StateObject private var settingsVM = SettingsViewModel()
    
    var body: some View {
        TabView {
            MainView()
                .tabItem { Label("Ana Ekran", systemImage: "house") }
                .environmentObject(converterVM)
            
            ConversionView()
                .tabItem { Label("Dönüşüm", systemImage: "arrow.triangle.2.circlepath") }
                .environmentObject(converterVM)
                .environmentObject(ConversionViewModel())
            
            SettingsView()
                .tabItem { Label("Ayarlar", systemImage: "gear") }
                .environmentObject(settingsVM)
        }
        .preferredColorScheme(settingsVM.colorScheme) // 🔹 Burada tüm tablar için tema uygulanıyor
    }
}

#Preview {
    ContentView()
}

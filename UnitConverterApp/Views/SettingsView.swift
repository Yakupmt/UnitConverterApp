import SwiftUI
struct SettingsView: View {
    @EnvironmentObject var settingsVM: SettingsViewModel
    
    var body: some View {
        Form {
            Section(header: Text("Tema")) {
                Picker("Tema", selection: $settingsVM.settings.selectedTheme) {
                    Text("Açık").tag("Light")
                    Text("Koyu").tag("Dark")
                }
                .pickerStyle(.segmented)
                .onChange(of: settingsVM.settings.selectedTheme) { _ in
                    settingsVM.saveSettings() // Tema değiştiğinde hemen kaydet
                }
            }

            Section(header: Text("Varsayılan Kategori")) {
                Picker("Kategori", selection: $settingsVM.settings.defaultCategory) {
                    ForEach(UnitCategory.allCases) { category in
                        Text(category.rawValue).tag(category)
                    }
                }
            }
        }
        .navigationTitle("Ayarlar")
        .onDisappear {
            settingsVM.saveSettings()
        }
    }
}

#Preview {
    SettingsView()
}

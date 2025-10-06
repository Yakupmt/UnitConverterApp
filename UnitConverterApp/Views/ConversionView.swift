import SwiftUI

struct ConversionView: View {
    @EnvironmentObject var converterVM: ConversionViewModel
    @EnvironmentObject var mainVM: UnitConverterViewModel
    @EnvironmentObject var settingsVM: SettingsViewModel
    
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                
                // Giriş Alanı
                VStack(alignment: .leading, spacing: 10) {
                    Text("Değer Girin")
                        .font(.headline)
                        .foregroundColor(.secondary)
                    
                    TextField("0", text: $converterVM.inputValue)
                        .textFieldStyle(.roundedBorder)
                        .keyboardType(.decimalPad)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                        .shadow(radius: 2)
                }
                .padding(.horizontal)
                
                // Birim Seçimi
                HStack(spacing: 12) {

                    // Kaynak birim
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Kaynak")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        Picker("Kaynak", selection: $converterVM.fromUnit) {
                            ForEach(converterVM.availableUnits, id: \.self) { unit in
                                Text(unit)
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.3) // Yazı küçülecek
                            }
                        }
                        .pickerStyle(.menu)
                        .frame(maxWidth: .infinity) // Tek satır ve genişlik eşit
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(10)
                        .shadow(radius: 2)
                    }

                    // Arrow
                    Image(systemName: "arrow.right.circle.fill")
                        .font(.title2)
                        .foregroundColor(.blue)

                    // Hedef birim
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Hedef")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        Picker("Hedef", selection: $converterVM.toUnit) {
                            ForEach(converterVM.availableUnits, id: \.self) { unit in
                                Text(unit)
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.3)
                            }
                        }
                        .pickerStyle(.menu)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(10)
                        .shadow(radius: 2)
                    }
                }
                .padding(.horizontal)
                // Dönüştür Butonu
                Button(action: {
                    if let category = mainVM.selectedCategory {
                        converterVM.convert(category: category)
                    }
                }) {
                    Text("Dönüştür")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(15)
                        .shadow(radius: 3)
                }
                .padding(.horizontal)
                
                // Sonuç Kartı
                if !converterVM.resultValue.isEmpty {
                    VStack(spacing: 10) {
                        Text("Sonuç")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        Text(converterVM.resultValue)
                            .font(.largeTitle)
                            .bold()
                            .foregroundColor(.blue)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color(.systemGray6))
                    .cornerRadius(15)
                    .shadow(radius: 2)
                    .padding(.horizontal)
                }
                
                Spacer()
            }
            .padding(.vertical)
        }
        .navigationTitle(mainVM.selectedCategory?.rawValue ?? "Dönüşüm")
        .preferredColorScheme(settingsVM.colorScheme)
        .onAppear {
            if let category = mainVM.selectedCategory {
                converterVM.updateUnits(for: category)
            }
        }
    }
}

#Preview {
    ConversionView()
        .environmentObject(ConversionViewModel())
        .environmentObject(UnitConverterViewModel())
        .environmentObject(SettingsViewModel())
}

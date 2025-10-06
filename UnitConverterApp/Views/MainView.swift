import SwiftUI

struct MainView: View {
    @EnvironmentObject var viewModel: UnitConverterViewModel
    @StateObject private var conversionVM = ConversionViewModel() // Tek instance
    
    var body: some View {
        NavigationStack {
            VStack {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 120))], spacing: 20) {
                    ForEach(viewModel.categories) { category in
                        NavigationLink(
                            destination: ConversionView()
                                .environmentObject(viewModel) // UnitConverterViewModel
                                .environmentObject(conversionVM) // Tek instance
                                .onAppear {
                                    // Seçilen kategoriye göre birimleri güncelle
                                    conversionVM.updateUnits(for: category)
                                }
                        ) {
                            CategoryCardView(category: category)
                        }
                        .simultaneousGesture(TapGesture().onEnded {
                            viewModel.selectedCategory = category
                        })
                    }
                }
                .padding()
            }
            .navigationTitle("Birim Dönüştürücü")
        }
    }
}

#Preview {
    MainView()
        .environmentObject(UnitConverterViewModel())
}

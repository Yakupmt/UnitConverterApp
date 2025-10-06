import SwiftUI
struct CategoryCardView: View {
    let category: UnitCategory
    
    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: category.iconName)
                .font(.largeTitle)
                .foregroundColor(.blue)
            Text(category.rawValue)
                .font(.headline)
        }
        .frame(maxWidth: .infinity, minHeight: 100)
        .background(.ultraThinMaterial)
        .cornerRadius(16)
        .shadow(radius: 4)
    }
}

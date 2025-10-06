import SwiftUI
import Foundation
import Combine

final class UnitConverterViewModel: ObservableObject {
    @Published var categories: [UnitCategory] = UnitCategory.allCases
    @Published var selectedCategory: UnitCategory? = nil
}

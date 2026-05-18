import SwiftUI

struct FoodItem: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let emoji: String
    let category: FoodCategory
    let moodTags: [String]
    let color: Color
}

enum FoodCategory: String, CaseIterable, Hashable {
    case thai = "Thai"
    case japanese = "Japanese"
    case korean = "Korean"
    case western = "Western"
    case comfort = "Comfort"
    case spicy = "Spicy"
}


import SwiftUI

struct FoodItem: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let emoji: String
    let category: FoodCategory
    let moodTags: [String]
    let budget: BudgetTier
    let servingStyle: ServingStyle
    let decisionNote: String
    let searchKeywords: [String]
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

enum BudgetTier: String, CaseIterable, Hashable {
    case saver = "ประหยัด"
    case casual = "กลาง ๆ"
    case treat = "จัดเต็ม"
}

enum ServingStyle: String, CaseIterable, Hashable {
    case solo = "กินคนเดียว"
    case pair = "กินสองคน"
    case group = "กินหลายคน"
}

enum NearbyRadius: Int, CaseIterable, Identifiable {
    case one = 1
    case three = 3
    case five = 5
    case ten = 10

    var id: Int { rawValue }
    var title: String { "\(rawValue) km" }
    var mapPhrase: String { "within \(rawValue) km" }
}

enum FoodMood: String, CaseIterable, Identifiable {
    case quick
    case comfort
    case spicy
    case fresh
    case sharing
    case cozy
    case crispy
    case full

    var id: String { rawValue }

    var title: String {
        switch self {
        case .quick: "เร็ว ๆ"
        case .comfort: "คอมฟอร์ต"
        case .spicy: "เผ็ดแซ่บ"
        case .fresh: "สดชื่น"
        case .sharing: "กินด้วยกัน"
        case .cozy: "อุ่น ๆ"
        case .crispy: "กรอบ"
        case .full: "อิ่มหนัก"
        }
    }
}


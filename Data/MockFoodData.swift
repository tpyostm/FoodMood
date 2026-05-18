import SwiftUI

enum MockFoodData {
    static let foods: [FoodItem] = [
        FoodItem(
            name: "กะเพราไข่ดาว",
            emoji: "🍳",
            category: .thai,
            moodTags: ["quick", "comfort", "classic"],
            color: AppColors.butter
        ),
        FoodItem(
            name: "ชาบู",
            emoji: "🥘",
            category: .comfort,
            moodTags: ["sharing", "warm", "group"],
            color: AppColors.mint
        ),
        FoodItem(
            name: "ส้มตำ",
            emoji: "🌶️",
            category: .spicy,
            moodTags: ["spicy", "fresh", "thai"],
            color: AppColors.pastelPink
        ),
        FoodItem(
            name: "ราเมง",
            emoji: "🍜",
            category: .japanese,
            moodTags: ["warm", "noodle", "cozy"],
            color: AppColors.sky
        ),
        FoodItem(
            name: "ข้าวหน้าเนื้อ",
            emoji: "🍚",
            category: .japanese,
            moodTags: ["rice", "savory", "full"],
            color: AppColors.peach
        ),
        FoodItem(
            name: "ไก่ทอดเกาหลี",
            emoji: "🍗",
            category: .korean,
            moodTags: ["crispy", "sharing", "sauce"],
            color: AppColors.butter
        ),
        FoodItem(
            name: "พิซซ่า",
            emoji: "🍕",
            category: .western,
            moodTags: ["party", "cheesy", "easy"],
            color: AppColors.mint
        ),
        FoodItem(
            name: "หมูกระทะ",
            emoji: "🥓",
            category: .comfort,
            moodTags: ["group", "grill", "fun"],
            color: AppColors.pastelPink
        )
    ]
}

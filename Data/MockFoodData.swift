import SwiftUI

enum MockFoodData {
    static let foods: [FoodItem] = [
        FoodItem(
            name: "กะเพราไข่ดาว",
            emoji: "🍳",
            category: .thai,
            moodTags: ["quick", "comfort", "classic"],
            budget: .saver,
            servingStyle: .solo,
            decisionNote: "เร็ว อิ่ม คุ้นเคย และเหมาะกับวันที่ไม่อยากคิดเยอะ",
            searchKeywords: ["กะเพรา", "อาหารตามสั่ง", "Thai food"],
            color: AppColors.butter
        ),
        FoodItem(
            name: "ชาบู",
            emoji: "🥘",
            category: .comfort,
            moodTags: ["sharing", "warm", "group"],
            budget: .treat,
            servingStyle: .group,
            decisionNote: "ดีเวลามีหลายคน เพราะทุกคนเลือกของที่ชอบลงหม้อได้",
            searchKeywords: ["ชาบู", "hot pot", "shabu"],
            color: AppColors.mint
        ),
        FoodItem(
            name: "ส้มตำ",
            emoji: "🌶️",
            category: .spicy,
            moodTags: ["spicy", "fresh", "thai"],
            budget: .saver,
            servingStyle: .pair,
            decisionNote: "รสจัด สด และตัดเลี่ยน เหมาะกับวันที่อยากตื่นตัว",
            searchKeywords: ["ส้มตำ", "อาหารอีสาน", "papaya salad"],
            color: AppColors.pastelPink
        ),
        FoodItem(
            name: "ราเมง",
            emoji: "🍜",
            category: .japanese,
            moodTags: ["warm", "noodle", "cozy"],
            budget: .casual,
            servingStyle: .solo,
            decisionNote: "ซุปอุ่น ๆ ช่วยให้มื้อเดี่ยวรู้สึกเป็นมื้อจริงขึ้น",
            searchKeywords: ["ราเมง", "ramen", "Japanese noodle"],
            color: AppColors.sky
        ),
        FoodItem(
            name: "ข้าวหน้าเนื้อ",
            emoji: "🍚",
            category: .japanese,
            moodTags: ["rice", "savory", "full"],
            budget: .casual,
            servingStyle: .solo,
            decisionNote: "จานเดียวจบ เหมาะกับตอนหิวมากและอยากได้โปรตีนแน่น ๆ",
            searchKeywords: ["ข้าวหน้าเนื้อ", "gyudon", "Japanese rice bowl"],
            color: AppColors.peach
        ),
        FoodItem(
            name: "ไก่ทอดเกาหลี",
            emoji: "🍗",
            category: .korean,
            moodTags: ["crispy", "sharing", "sauce"],
            budget: .casual,
            servingStyle: .pair,
            decisionNote: "กรอบ ซอสชัด แชร์ง่าย และเข้ากับวันที่อยากกินอะไรสนุก ๆ",
            searchKeywords: ["ไก่ทอดเกาหลี", "Korean fried chicken"],
            color: AppColors.butter
        ),
        FoodItem(
            name: "พิซซ่า",
            emoji: "🍕",
            category: .western,
            moodTags: ["party", "cheesy", "easy"],
            budget: .treat,
            servingStyle: .group,
            decisionNote: "สั่งง่าย แบ่งง่าย เหมาะกับกลุ่มที่รสนิยมต่างกัน",
            searchKeywords: ["พิซซ่า", "pizza"],
            color: AppColors.mint
        ),
        FoodItem(
            name: "หมูกระทะ",
            emoji: "🥓",
            category: .comfort,
            moodTags: ["group", "grill", "fun"],
            budget: .treat,
            servingStyle: .group,
            decisionNote: "เป็นมื้อกิจกรรม เหมาะกับวันที่อยากคุยยาว ๆ มากกว่ากินเร็ว",
            searchKeywords: ["หมูกระทะ", "grill buffet", "bbq"],
            color: AppColors.pastelPink
        )
    ]
}

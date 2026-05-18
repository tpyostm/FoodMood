import SwiftUI

enum GameMode: String, CaseIterable, Identifiable {
    case solo
    case couple
    case group

    var id: String { rawValue }

    var title: String {
        switch self {
        case .solo: "Solo Mode"
        case .couple: "Couple Mode"
        case .group: "Group Mode"
        }
    }

    var thaiTitle: String {
        switch self {
        case .solo: "ฉายเดี่ยว"
        case .couple: "คู่รัก"
        case .group: "แก๊งเพื่อน / ครอบครัว"
        }
    }

    var description: String {
        switch self {
        case .solo:
            "Tap once and let the app pick a menu for you."
        case .couple:
            "Take turns swiping food cards on one device until you match."
        case .group:
            "Pass the phone around, collect picks, then spin the roulette."
        }
    }

    var icon: String {
        switch self {
        case .solo: "sparkles"
        case .couple: "heart.fill"
        case .group: "party.popper.fill"
        }
    }

    var emoji: String {
        switch self {
        case .solo: "🍳"
        case .couple: "💞"
        case .group: "🎡"
        }
    }

    var background: Color {
        switch self {
        case .solo: AppColors.butter
        case .couple: AppColors.pastelPink
        case .group: AppColors.mint
        }
    }
}


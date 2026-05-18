import SwiftUI

enum AppColors {
    static let cream = Color(hex: "F8F2E4")
    static let creamDeep = Color(hex: "EEE5D4")
    static let pastelPink = Color(hex: "F4A6C9")
    static let blush = Color(hex: "FFF8EA")
    static let butter = Color(hex: "F6DE74")
    static let mint = Color(hex: "A5E7B0")
    static let sky = Color(hex: "8CD8CB")
    static let peach = Color(hex: "F5B078")
    static let cocoa = Color(hex: "06493F")
    static let cocoaSoft = Color(hex: "6F827C")
    static let paper = Color(hex: "FFFDF4")
    static let inkSoft = Color(hex: "143E38")
    static let mist = Color(hex: "F1EAD8")
    static let white = Color.white
    static let shadow = Color(hex: "06493F").opacity(0.12)
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)

        let red: UInt64
        let green: UInt64
        let blue: UInt64

        switch hex.count {
        case 6:
            red = (int >> 16) & 0xFF
            green = (int >> 8) & 0xFF
            blue = int & 0xFF
        default:
            red = 255
            green = 255
            blue = 255
        }

        self.init(
            .sRGB,
            red: Double(red) / 255,
            green: Double(green) / 255,
            blue: Double(blue) / 255,
            opacity: 1
        )
    }
}

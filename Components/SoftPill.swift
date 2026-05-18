import SwiftUI

struct SoftPill: View {
    let text: String
    let icon: String?
    var background: Color = AppColors.white
    var foreground: Color = AppColors.cocoa

    var body: some View {
        HStack(spacing: AppSpacing.xs) {
            if let icon {
                Image(systemName: icon)
                    .font(.caption.weight(.bold))
            }

            Text(text)
                .font(AppTypography.caption)
        }
        .foregroundStyle(foreground)
        .padding(.horizontal, AppSpacing.md)
        .padding(.vertical, AppSpacing.sm)
        .background(background, in: Capsule())
        .shadow(color: AppColors.shadow, radius: 10, y: 5)
    }
}

#Preview {
    HStack {
        SoftPill(text: "One device", icon: "iphone")
        SoftPill(text: "No group install", icon: "sparkles", background: AppColors.butter)
    }
    .padding()
    .background(AppColors.cream)
}

import SwiftUI

struct FoodBubble: View {
    let food: FoodItem

    var body: some View {
        HStack(spacing: AppSpacing.xs) {
            Text(food.emoji)
            Text(food.name)
                .lineLimit(1)
        }
        .font(.system(.subheadline, design: .rounded).weight(.bold))
        .foregroundStyle(AppColors.cocoa)
        .padding(.horizontal, AppSpacing.md)
        .padding(.vertical, AppSpacing.sm)
        .background(food.color.opacity(0.76), in: Capsule())
        .overlay {
            Capsule()
                .stroke(.white.opacity(0.7), lineWidth: 1.5)
        }
    }
}

#Preview {
    FlowPreview()
        .padding()
        .background(AppColors.cream)
}

private struct FlowPreview: View {
    var body: some View {
        VStack(alignment: .leading) {
            ForEach(MockFoodData.foods.prefix(4)) { food in
                FoodBubble(food: food)
            }
        }
    }
}


import SwiftUI

struct SoloScreen: View {
    let foods: [FoodItem]
    @State private var selectedFood: FoodItem?
    @State private var isRolling = false
    @State private var rollCount = 0

    var body: some View {
        ZStack {
            AppColors.cream.ignoresSafeArea()
            VStack(spacing: AppSpacing.xl) {
                VStack(spacing: AppSpacing.sm) {
                    Text("Solo Mode")
                        .font(AppTypography.heroTitle)
                        .foregroundStyle(AppColors.cocoa)

                    Text("Tap once and let the app decide your meal mood.")
                        .font(AppTypography.body)
                        .foregroundStyle(AppColors.cocoaSoft)
                        .multilineTextAlignment(.center)
                }

                resultCard

                BouncyButton(action: rollFood) {
                    Text(isRolling ? "Rolling..." : "Random now")
                        .font(AppTypography.headline)
                        .foregroundStyle(.white)
                        .padding(.horizontal, AppSpacing.xl)
                        .padding(.vertical, AppSpacing.md)
                        .background(AppColors.cocoa, in: Capsule())
                }
                .disabled(isRolling)

                if let selectedFood {
                    VStack(spacing: AppSpacing.sm) {
                        Text("Why this might fit")
                            .font(AppTypography.headline)
                            .foregroundStyle(AppColors.cocoa)

                        HStack {
                            ForEach(selectedFood.moodTags, id: \.self) { tag in
                                SoftPill(text: tag, icon: nil, background: AppColors.white.opacity(0.82))
                            }
                        }
                    }
                }
            }
            .padding(AppSpacing.lg)
        }
        .navigationTitle("ฉายเดี่ยว")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var resultCard: some View {
        VStack(spacing: AppSpacing.md) {
            Text(selectedFood?.emoji ?? "🎲")
                .font(.system(size: 104))
                .scaleEffect(isRolling ? 1.14 : 1)
                .rotationEffect(.degrees(isRolling ? 8 : 0))
                .animation(.spring(response: 0.26, dampingFraction: 0.48), value: isRolling)

            Text(selectedFood?.name ?? "Tap to random")
                .font(AppTypography.title)
                .foregroundStyle(AppColors.cocoa)

            Text(selectedFood?.category.rawValue ?? "Let FoodMood pick from the menu library.")
                .font(AppTypography.body)
                .foregroundStyle(AppColors.cocoaSoft)
        }
        .frame(maxWidth: .infinity)
        .padding(AppSpacing.xl)
        .background((selectedFood?.color ?? AppColors.butter).opacity(0.9), in: RoundedRectangle(cornerRadius: 28, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(AppColors.cocoa.opacity(0.12), lineWidth: 1)
        }
        .shadow(color: AppColors.shadow, radius: 14, y: 8)
        .id(rollCount)
        .transition(.scale.combined(with: .opacity))
    }

    private func rollFood() {
        guard !isRolling else { return }
        isRolling = true

        var step = 0
        Timer.scheduledTimer(withTimeInterval: 0.08, repeats: true) { timer in
            selectedFood = foods.randomElement()
            step += 1

            if step >= 12 {
                timer.invalidate()
                rollCount += 1
                withAnimation(.spring(response: 0.48, dampingFraction: 0.58)) {
                    selectedFood = foods.randomElement()
                    isRolling = false
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        SoloScreen(foods: MockFoodData.foods)
    }
}

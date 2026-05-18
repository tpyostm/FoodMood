import SwiftUI

struct CoupleScreen: View {
    let foods: [FoodItem]
    @State private var currentIndex = 0
    @State private var playerOnePicks: Set<UUID> = []
    @State private var playerTwoPicks: Set<UUID> = []
    @State private var turn: CoupleTurn = .playerOne
    @State private var dragOffset: CGSize = .zero
    @State private var matchedFood: FoodItem?

    var body: some View {
        ZStack {
            AppColors.cream.ignoresSafeArea()

            VStack(spacing: AppSpacing.lg) {
                header

                if let matchedFood {
                    matchView(food: matchedFood)
                } else if currentIndex < foods.count {
                    swipeCard(food: foods[currentIndex])
                } else {
                    noMatchView
                }

                helperText
            }
            .padding(AppSpacing.lg)
        }
        .navigationTitle("คู่รัก")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var header: some View {
        VStack(spacing: AppSpacing.sm) {
            Text("Couple Mode")
                .font(AppTypography.heroTitle)
                .foregroundStyle(AppColors.cocoa)

            Text(turn.title)
                .font(AppTypography.headline)
                .foregroundStyle(AppColors.cocoaSoft)

            Text("Swipe right to like • Swipe left to skip")
                .font(.system(.subheadline, design: .rounded).weight(.bold))
                .foregroundStyle(AppColors.cocoaSoft.opacity(0.82))

            SoftPill(
                text: "\(currentIndex + 1 <= foods.count ? currentIndex + 1 : foods.count)/\(foods.count) cards",
                icon: "rectangle.stack.fill",
                background: AppColors.white.opacity(0.82)
            )
        }
    }

    private func swipeCard(food: FoodItem) -> some View {
        VStack(spacing: AppSpacing.md) {
            Text(food.emoji)
                .font(.system(size: 110))

            Text(food.name)
                .font(AppTypography.title)
                .foregroundStyle(AppColors.cocoa)

            Text(food.category.rawValue)
                .font(AppTypography.headline)
                .foregroundStyle(AppColors.cocoaSoft)

            HStack {
                ForEach(food.moodTags, id: \.self) { tag in
                    SoftPill(text: tag, icon: nil, background: AppColors.white.opacity(0.78))
                }
            }
        }
        .frame(maxWidth: .infinity, minHeight: 360)
        .padding(AppSpacing.xl)
        .background(food.color.opacity(0.9), in: RoundedRectangle(cornerRadius: 28, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(AppColors.cocoa.opacity(0.12), lineWidth: 1)
        }
        .overlay(alignment: dragOffset.width > 40 ? .topLeading : .topTrailing) {
            if abs(dragOffset.width) > 40 {
                Text(dragOffset.width > 0 ? "LIKE" : "SKIP")
                    .font(.system(.title2, design: .rounded).weight(.heavy))
                    .foregroundStyle(AppColors.white)
                    .padding(AppSpacing.md)
                    .background(AppColors.cocoa, in: Capsule())
                    .padding(AppSpacing.md)
            }
        }
        .shadow(color: AppColors.shadow, radius: 24, y: 16)
        .offset(dragOffset)
        .rotationEffect(.degrees(Double(dragOffset.width / 18)))
        .gesture(
            DragGesture()
                .onChanged { value in
                    dragOffset = value.translation
                }
                .onEnded { value in
                    if value.translation.width > 90 {
                        chooseCurrent(liked: true)
                    } else if value.translation.width < -90 {
                        chooseCurrent(liked: false)
                    } else {
                        withAnimation(.spring(response: 0.38, dampingFraction: 0.72)) {
                            dragOffset = .zero
                        }
                    }
                }
        )
        .animation(.spring(response: 0.36, dampingFraction: 0.72), value: dragOffset)
    }

    private var helperText: some View {
        HStack(spacing: AppSpacing.md) {
            SoftPill(text: "← skip", icon: "xmark", background: AppColors.white.opacity(0.72))
            SoftPill(text: "like →", icon: "heart.fill", background: AppColors.pastelPink.opacity(0.72))
        }
        .opacity(matchedFood == nil && currentIndex < foods.count ? 1 : 0)
    }

    private func matchView(food: FoodItem) -> some View {
        VStack(spacing: AppSpacing.md) {
            Text("It's a match!")
                .font(AppTypography.heroTitle)
                .foregroundStyle(AppColors.cocoa)

            Text(food.emoji)
                .font(.system(size: 110))

            Text(food.name)
                .font(AppTypography.title)
                .foregroundStyle(AppColors.cocoa)

            BouncyButton {
                reset()
            } label: {
                Text("Play again")
                    .font(AppTypography.headline)
                    .foregroundStyle(.white)
                    .padding(.horizontal, AppSpacing.xl)
                    .padding(.vertical, AppSpacing.md)
                    .background(AppColors.cocoa, in: Capsule())
            }
        }
        .frame(maxWidth: .infinity, minHeight: 360)
        .padding(AppSpacing.xl)
        .background(AppColors.paper, in: RoundedRectangle(cornerRadius: 28, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(AppColors.cocoa.opacity(0.12), lineWidth: 1)
        }
        .shadow(color: AppColors.shadow, radius: 24, y: 16)
    }

    private var noMatchView: some View {
        VStack(spacing: AppSpacing.md) {
            Text("🥲")
                .font(.system(size: 92))

            Text("No match yet")
                .font(AppTypography.title)
                .foregroundStyle(AppColors.cocoa)

            Text("Try again with a different mood or add more foods later.")
                .font(AppTypography.body)
                .foregroundStyle(AppColors.cocoaSoft)
                .multilineTextAlignment(.center)

            BouncyButton {
                reset()
            } label: {
                Text("Restart swipes")
                    .font(AppTypography.headline)
                    .foregroundStyle(.white)
                    .padding(.horizontal, AppSpacing.xl)
                    .padding(.vertical, AppSpacing.md)
                    .background(AppColors.cocoa, in: Capsule())
            }
        }
        .frame(maxWidth: .infinity, minHeight: 360)
        .padding(AppSpacing.xl)
        .background(AppColors.white.opacity(0.82), in: RoundedRectangle(cornerRadius: 38, style: .continuous))
        .shadow(color: AppColors.shadow, radius: 24, y: 16)
    }

    private func chooseCurrent(liked: Bool) {
        guard currentIndex < foods.count, matchedFood == nil else { return }
        let food = foods[currentIndex]

        if liked {
            if turn == .playerOne {
                playerOnePicks.insert(food.id)
            } else {
                playerTwoPicks.insert(food.id)
            }
        }

        if playerOnePicks.contains(food.id), playerTwoPicks.contains(food.id) {
            withAnimation(.spring(response: 0.48, dampingFraction: 0.62)) {
                matchedFood = food
                dragOffset = .zero
            }
            return
        }

        withAnimation(.spring(response: 0.34, dampingFraction: 0.72)) {
            dragOffset = liked ? CGSize(width: 420, height: 0) : CGSize(width: -420, height: 0)
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.16) {
            withAnimation(.spring(response: 0.36, dampingFraction: 0.78)) {
                dragOffset = .zero
                currentIndex += 1
                turn.toggle()
            }
        }
    }

    private func reset() {
        currentIndex = 0
        playerOnePicks = []
        playerTwoPicks = []
        matchedFood = nil
        turn = .playerOne
        dragOffset = .zero
    }
}

private enum CoupleTurn {
    case playerOne
    case playerTwo

    var title: String {
        switch self {
        case .playerOne: "Player 1 swipe"
        case .playerTwo: "Player 2 swipe"
        }
    }

    mutating func toggle() {
        self = self == .playerOne ? .playerTwo : .playerOne
    }
}

#Preview {
    NavigationStack {
        CoupleScreen(foods: MockFoodData.foods)
    }
}

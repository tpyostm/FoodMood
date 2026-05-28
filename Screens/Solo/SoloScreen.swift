import SwiftUI

struct SoloScreen: View {
    let foods: [FoodItem]
    @State private var selectedFood: FoodItem?
    @State private var selectedMood: FoodMood?
    @State private var selectedBudget: BudgetTier?
    @State private var selectedRadius: NearbyRadius = .three
    @State private var recentFoodIDs: [UUID] = []
    @State private var isRolling = false
    @State private var rollCount = 0

    var body: some View {
        ZStack {
            AppColors.cream.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: AppSpacing.xl) {
                    VStack(spacing: AppSpacing.sm) {
                        Text("Solo Mode")
                            .font(AppTypography.heroTitle)
                            .foregroundStyle(AppColors.cocoa)

                        Text("Tell FoodMood what kind of meal fits right now, then let it choose from a smarter shortlist.")
                            .font(AppTypography.body)
                            .foregroundStyle(AppColors.cocoaSoft)
                            .multilineTextAlignment(.center)
                    }

                    filterPanel

                    resultCard

                    BouncyButton(action: rollFood) {
                        Text(isRolling ? "Rolling..." : "Pick from \(filteredFoods.count) menus")
                            .font(AppTypography.headline)
                            .foregroundStyle(.white)
                            .padding(.horizontal, AppSpacing.xl)
                            .padding(.vertical, AppSpacing.md)
                            .background(filteredFoods.isEmpty ? AppColors.cocoaSoft : AppColors.cocoa, in: Capsule())
                    }
                    .disabled(isRolling || filteredFoods.isEmpty)

                    if let selectedFood {
                        VStack(spacing: AppSpacing.sm) {
                            Text("Why this fits")
                                .font(AppTypography.headline)
                                .foregroundStyle(AppColors.cocoa)

                            Text(selectedFood.decisionNote)
                                .font(AppTypography.body)
                                .foregroundStyle(AppColors.cocoaSoft)
                                .multilineTextAlignment(.center)

                            HStack {
                                SoftPill(text: selectedFood.budget.rawValue, icon: "banknote", background: AppColors.white.opacity(0.82))
                                SoftPill(text: selectedFood.servingStyle.rawValue, icon: "person.2.fill", background: AppColors.white.opacity(0.82))
                            }

                            HStack {
                                ForEach(selectedFood.moodTags, id: \.self) { tag in
                                    SoftPill(text: tag, icon: nil, background: AppColors.white.opacity(0.82))
                                }
                            }
                        }

                        nearbyPanel(for: selectedFood)
                    }
                }
                .padding(AppSpacing.lg)
            }
        }
        .navigationTitle("ฉายเดี่ยว")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var filterPanel: some View {
        VStack(alignment: .leading, spacing: AppSpacing.md) {
            HStack {
                Text("Decision filters")
                    .font(AppTypography.headline)
                    .foregroundStyle(AppColors.cocoa)

                Spacer()

                SoftPill(text: "\(filteredFoods.count) matches", icon: "line.3.horizontal.decrease.circle.fill", background: AppColors.white.opacity(0.82))
            }

            VStack(alignment: .leading, spacing: AppSpacing.sm) {
                Text("Mood")
                    .font(AppTypography.caption)
                    .foregroundStyle(AppColors.cocoaSoft)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: AppSpacing.sm) {
                        filterChip("อะไรก็ได้", isSelected: selectedMood == nil) {
                            selectedMood = nil
                        }

                        ForEach(FoodMood.allCases) { mood in
                            filterChip(mood.title, isSelected: selectedMood == mood) {
                                selectedMood = mood
                            }
                        }
                    }
                    .padding(.vertical, 2)
                }
            }

            VStack(alignment: .leading, spacing: AppSpacing.sm) {
                Text("Budget")
                    .font(AppTypography.caption)
                    .foregroundStyle(AppColors.cocoaSoft)

                HStack(spacing: AppSpacing.sm) {
                    filterChip("ทุกงบ", isSelected: selectedBudget == nil) {
                        selectedBudget = nil
                    }

                    ForEach(BudgetTier.allCases, id: \.self) { budget in
                        filterChip(budget.rawValue, isSelected: selectedBudget == budget) {
                            selectedBudget = budget
                        }
                    }
                }
            }
        }
        .padding(AppSpacing.md)
        .background(AppColors.paper, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(AppColors.cocoa.opacity(0.1), lineWidth: 1)
        }
    }

    private func filterChip(_ title: String, isSelected: Bool, resetsResult: Bool = true, action: @escaping () -> Void) -> some View {
        BouncyButton {
            withAnimation(.spring(response: 0.28, dampingFraction: 0.72)) {
                action()
                if resetsResult {
                    selectedFood = nil
                }
            }
        } label: {
            Text(title)
                .font(AppTypography.caption)
                .foregroundStyle(isSelected ? AppColors.white : AppColors.cocoa)
                .padding(.horizontal, AppSpacing.md)
                .padding(.vertical, AppSpacing.sm)
                .background(isSelected ? AppColors.cocoa : AppColors.white.opacity(0.82), in: Capsule())
                .overlay {
                    Capsule()
                        .stroke(AppColors.cocoa.opacity(isSelected ? 0 : 0.1), lineWidth: 1)
                }
        }
    }

    private var resultCard: some View {
        VStack(spacing: AppSpacing.md) {
            Text(selectedFood?.emoji ?? (filteredFoods.isEmpty ? "🫙" : "🎲"))
                .font(.system(size: 104))
                .scaleEffect(isRolling ? 1.14 : 1)
                .rotationEffect(.degrees(isRolling ? 8 : 0))
                .animation(.spring(response: 0.26, dampingFraction: 0.48), value: isRolling)

            Text(selectedFood?.name ?? (filteredFoods.isEmpty ? "No menu fits yet" : "Ready to decide"))
                .font(AppTypography.title)
                .foregroundStyle(AppColors.cocoa)

            Text(selectedFood?.category.rawValue ?? emptyStateText)
                .font(AppTypography.body)
                .foregroundStyle(AppColors.cocoaSoft)
                .multilineTextAlignment(.center)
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

    private func nearbyPanel(for food: FoodItem) -> some View {
        VStack(alignment: .leading, spacing: AppSpacing.md) {
            HStack {
                VStack(alignment: .leading, spacing: 3) {
                    Text("Find nearby")
                        .font(AppTypography.headline)
                        .foregroundStyle(AppColors.cocoa)

                    Text("Search Google Maps for places that match this pick.")
                        .font(AppTypography.caption)
                        .foregroundStyle(AppColors.cocoaSoft)
                }

                Spacer()

                Image(systemName: "map.fill")
                    .font(.title3.weight(.bold))
                    .foregroundStyle(AppColors.cocoa)
                    .frame(width: 42, height: 42)
                    .background(AppColors.butter.opacity(0.72), in: Circle())
            }

            HStack(spacing: AppSpacing.sm) {
                ForEach(NearbyRadius.allCases) { radius in
                    filterChip(radius.title, isSelected: selectedRadius == radius, resetsResult: false) {
                        selectedRadius = radius
                    }
                }
            }

            Link(destination: googleMapsURL(for: food)) {
                HStack {
                    Image(systemName: "location.magnifyingglass")
                    Text("Open Maps")
                    Spacer()
                    Text(selectedRadius.title)
                }
                .font(AppTypography.headline)
                .foregroundStyle(AppColors.white)
                .padding(.horizontal, AppSpacing.lg)
                .padding(.vertical, AppSpacing.md)
                .background(AppColors.cocoa, in: Capsule())
            }
            .buttonStyle(.plain)
        }
        .padding(AppSpacing.md)
        .background(AppColors.paper, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(AppColors.cocoa.opacity(0.1), lineWidth: 1)
        }
    }

    private var filteredFoods: [FoodItem] {
        foods.filter { food in
            let moodMatches = selectedMood.map { food.moodTags.contains($0.rawValue) } ?? true
            let budgetMatches = selectedBudget.map { food.budget == $0 } ?? true
            return moodMatches && budgetMatches
        }
    }

    private var emptyStateText: String {
        if filteredFoods.isEmpty {
            "Try loosening one filter so the shortlist has room to breathe."
        }
        return "FoodMood will avoid the last few picks when it can."
    }

    private func rollFood() {
        guard !isRolling, !filteredFoods.isEmpty else { return }
        isRolling = true

        var step = 0
        Timer.scheduledTimer(withTimeInterval: 0.08, repeats: true) { timer in
            selectedFood = filteredFoods.randomElement()
            step += 1

            if step >= 12 {
                timer.invalidate()
                rollCount += 1
                let freshFoods = filteredFoods.filter { !recentFoodIDs.contains($0.id) }
                let candidates = freshFoods.isEmpty ? filteredFoods : freshFoods
                withAnimation(.spring(response: 0.48, dampingFraction: 0.58)) {
                    selectedFood = candidates.randomElement()
                    isRolling = false
                }
                if let selectedFood {
                    recentFoodIDs.append(selectedFood.id)
                    recentFoodIDs = Array(recentFoodIDs.suffix(3))
                }
            }
        }
    }

    private func googleMapsURL(for food: FoodItem) -> URL {
        let query = "\(food.searchKeywords.joined(separator: " ")) near me \(selectedRadius.mapPhrase)"
        let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? food.name
        return URL(string: "https://www.google.com/maps/search/?api=1&query=\(encodedQuery)")!
    }
}

#Preview {
    NavigationStack {
        SoloScreen(foods: MockFoodData.foods)
    }
}

import SwiftUI

struct HomeScreen: View {
    @State private var animateHeader = false
    @State private var selectedMode: GameMode?

    private let foods = MockFoodData.foods

    var body: some View {
        ZStack {
            AppColors.cream
                .ignoresSafeArea()

            backgroundBlobs

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: AppSpacing.lg) {
                    header

                    decisionKitSection

                    modeSection

                    foodPreviewSection
                }
                .padding(.horizontal, AppSpacing.lg)
                .padding(.top, AppSpacing.lg)
                .padding(.bottom, AppSpacing.xxl)
            }
        }
        .navigationDestination(item: $selectedMode) { mode in
            destination(for: mode)
        }
        .onAppear {
            withAnimation(.spring(response: 0.72, dampingFraction: 0.72).delay(0.1)) {
                animateHeader = true
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: AppSpacing.md) {
            HStack {
                SoftPill(text: "FOOD DECISION", icon: nil, background: AppColors.cocoa, foreground: AppColors.white)

                Spacer()

                Image(systemName: "line.3.horizontal")
                    .font(.title2.weight(.bold))
                    .foregroundStyle(AppColors.cocoa)
            }

            VStack(alignment: .leading, spacing: AppSpacing.sm) {
                Text("วันนี้กินอะไรดี?")
                    .font(.system(size: 42, weight: .heavy, design: .rounded))
                    .foregroundStyle(AppColors.cocoa)
                    .minimumScaleFactor(0.8)

                Text("Choose a mode, pass the phone, and end the food debate with a simple flow.")
                    .font(AppTypography.body)
                    .foregroundStyle(AppColors.cocoaSoft)
                    .lineSpacing(3)
            }

            EditorialFoodScene()
        }
        .opacity(animateHeader ? 1 : 0)
        .offset(y: animateHeader ? 0 : 18)
    }

    private var modeSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.md) {
            Text("Choose your mood")
                .font(AppTypography.title)
                .foregroundStyle(AppColors.cocoa)

            ForEach(Array(GameMode.allCases.enumerated()), id: \.element.id) { index, mode in
                ModeCard(mode: mode) {
                    selectedMode = mode
                }
                .opacity(animateHeader ? 1 : 0)
                .offset(y: animateHeader ? 0 : 22)
                .animation(
                    .spring(response: 0.62, dampingFraction: 0.72).delay(0.12 + Double(index) * 0.08),
                    value: animateHeader
                )
            }
        }
    }

    private var decisionKitSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.md) {
            HStack {
                Text("Decision kit")
                    .font(AppTypography.headline)
                    .foregroundStyle(AppColors.cocoa)

                Spacer()

                SoftPill(text: "less debating", icon: "sparkles", background: AppColors.white.opacity(0.82))
            }

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: AppSpacing.sm) {
                decisionMetric("Mood", value: "8 filters", icon: "face.smiling")
                decisionMetric("Budget", value: "3 tiers", icon: "banknote")
                decisionMetric("Solo", value: "avoid repeats", icon: "shuffle")
                decisionMetric("Maps", value: "nearby search", icon: "map.fill")
            }
        }
        .padding(AppSpacing.md)
        .background(AppColors.paper.opacity(0.78), in: RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(AppColors.cocoa.opacity(0.08), lineWidth: 1)
        }
    }

    private func decisionMetric(_ title: String, value: String, icon: String) -> some View {
        HStack(spacing: AppSpacing.sm) {
            Image(systemName: icon)
                .font(.headline.weight(.bold))
                .foregroundStyle(AppColors.cocoa)
                .frame(width: 30, height: 30)
                .background(AppColors.butter.opacity(0.7), in: Circle())

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(AppTypography.caption)
                    .foregroundStyle(AppColors.cocoaSoft)

                Text(value)
                    .font(.system(.subheadline, design: .rounded).weight(.heavy))
                    .foregroundStyle(AppColors.cocoa)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }

            Spacer(minLength: 0)
        }
        .padding(AppSpacing.sm)
        .background(AppColors.white.opacity(0.62), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private var foodPreviewSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.md) {
            HStack {
                Text("Mock menu library")
                    .font(AppTypography.headline)
                    .foregroundStyle(AppColors.cocoa)

                Spacer()

                Text("Ready for Step 2")
                    .font(AppTypography.caption)
                    .foregroundStyle(AppColors.cocoaSoft)
            }

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 138), spacing: AppSpacing.sm)], spacing: AppSpacing.sm) {
                ForEach(foods) { food in
                    FoodBubble(food: food)
                }
            }
        }
        .padding(AppSpacing.md)
        .background(.white.opacity(0.62), in: RoundedRectangle(cornerRadius: 28, style: .continuous))
    }

    private var backgroundBlobs: some View {
        ZStack {
            Circle()
                .fill(AppColors.cocoa.opacity(0.035))
                .frame(width: 220, height: 220)
                .blur(radius: 32)
                .offset(x: 120, y: -290)

            Circle()
                .fill(AppColors.cocoa.opacity(0.025))
                .frame(width: 260, height: 260)
                .blur(radius: 38)
                .offset(x: -160, y: 190)
        }
    }

    @ViewBuilder
    private func destination(for mode: GameMode) -> some View {
        switch mode {
        case .solo:
            SoloScreen(foods: foods)
        case .couple:
            CoupleScreen(foods: foods)
        case .group:
            GroupScreen(foods: foods)
        }
    }
}

#Preview {
    NavigationStack {
        HomeScreen()
    }
}

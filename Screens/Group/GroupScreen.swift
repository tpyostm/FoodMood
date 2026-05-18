import SwiftUI

struct GroupScreen: View {
    let foods: [FoodItem]

    @State private var playerCount = 3
    @State private var currentPlayer = 1
    @State private var playerPicks: [Int: [FoodItem]] = [:]
    @State private var phase: GroupPhase = .setup
    @State private var rotation: Double = 0
    @State private var winner: FoodItem?
    @State private var isSpinning = false

    var body: some View {
        ZStack {
            AppColors.cream.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: AppSpacing.lg) {
                    header

                    switch phase {
                    case .setup:
                        setupView
                    case .picking:
                        pickingView
                    case .roulette:
                        rouletteView
                    }
                }
                .padding(AppSpacing.lg)
            }
        }
        .navigationTitle("แก๊งเพื่อน")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var header: some View {
        VStack(spacing: AppSpacing.sm) {
            Text("Group Mode")
                .font(AppTypography.heroTitle)
                .foregroundStyle(AppColors.cocoa)

            Text("Set how many people are at the table. Each person picks on this phone, then everyone spins together.")
                .font(AppTypography.body)
                .foregroundStyle(AppColors.cocoaSoft)
                .multilineTextAlignment(.center)
        }
    }

    private var setupView: some View {
        VStack(spacing: AppSpacing.lg) {
            VStack(spacing: AppSpacing.md) {
                Text("How many people?")
                    .font(AppTypography.title)
                    .foregroundStyle(AppColors.cocoa)

                HStack(spacing: AppSpacing.md) {
                    BouncyButton {
                        playerCount = max(2, playerCount - 1)
                    } label: {
                        Image(systemName: "minus")
                            .font(.title2.weight(.heavy))
                            .foregroundStyle(AppColors.cocoa)
                            .frame(width: 58, height: 58)
                            .background(AppColors.white.opacity(0.86), in: Circle())
                    }

                    Text("\(playerCount)")
                        .font(.system(size: 74, weight: .heavy, design: .rounded))
                        .foregroundStyle(AppColors.cocoa)
                        .frame(width: 110)

                    BouncyButton {
                        playerCount = min(12, playerCount + 1)
                    } label: {
                        Image(systemName: "plus")
                            .font(.title2.weight(.heavy))
                            .foregroundStyle(AppColors.cocoa)
                            .frame(width: 58, height: 58)
                            .background(AppColors.white.opacity(0.86), in: Circle())
                    }
                }

                Text("Minimum 2, maximum 12")
                    .font(AppTypography.caption)
                    .foregroundStyle(AppColors.cocoaSoft)
            }
            .padding(AppSpacing.xl)
            .frame(maxWidth: .infinity)
            .background(AppColors.paper, in: RoundedRectangle(cornerRadius: 26, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 26, style: .continuous)
                    .stroke(AppColors.cocoa.opacity(0.12), lineWidth: 1)
            }

            BouncyButton {
                startPicking()
            } label: {
                Text("Start picking")
                    .font(AppTypography.headline)
                    .foregroundStyle(.white)
                    .padding(.horizontal, AppSpacing.xl)
                    .padding(.vertical, AppSpacing.md)
                    .background(AppColors.cocoa, in: Capsule())
            }
        }
    }

    private var pickingView: some View {
        VStack(spacing: AppSpacing.lg) {
            VStack(spacing: AppSpacing.sm) {
                SoftPill(
                    text: "Player \(currentPlayer) of \(playerCount)",
                    icon: "person.fill",
                    background: AppColors.white.opacity(0.86)
                )

                Text("Choose what you want to eat")
                    .font(AppTypography.title)
                    .foregroundStyle(AppColors.cocoa)

                Text("Pick one or more menus, then pass the phone to the next person.")
                    .font(AppTypography.body)
                    .foregroundStyle(AppColors.cocoaSoft)
                    .multilineTextAlignment(.center)
            }

            foodPicker

            BouncyButton {
                nextPlayer()
            } label: {
                Text(currentPlayer == playerCount ? "Go to roulette" : "Next player")
                    .font(AppTypography.headline)
                    .foregroundStyle(.white)
                    .padding(.horizontal, AppSpacing.xl)
                    .padding(.vertical, AppSpacing.md)
                    .background(currentPicks.isEmpty ? AppColors.cocoaSoft : AppColors.cocoa, in: Capsule())
            }
            .disabled(currentPicks.isEmpty)
        }
    }

    private var rouletteView: some View {
        VStack(spacing: AppSpacing.lg) {
            roulette

            if let winner {
                winnerCard(food: winner)
            } else {
                Text("All picks are ready. Spin the table!")
                    .font(AppTypography.body)
                    .foregroundStyle(AppColors.cocoaSoft)
                    .multilineTextAlignment(.center)
            }

            BouncyButton(action: spinRoulette) {
                Text(isSpinning ? "Spinning..." : "Spin the table")
                    .font(AppTypography.headline)
                    .foregroundStyle(.white)
                    .padding(.horizontal, AppSpacing.xl)
                    .padding(.vertical, AppSpacing.md)
                    .background(AppColors.cocoa, in: Capsule())
            }
            .disabled(rouletteFoods.count < 2 || isSpinning)

            BouncyButton(action: reset) {
                Text("Start over")
                    .font(AppTypography.headline)
                    .foregroundStyle(AppColors.cocoa)
                    .padding(.horizontal, AppSpacing.lg)
                    .padding(.vertical, AppSpacing.md)
                    .background(AppColors.white.opacity(0.8), in: Capsule())
            }
        }
    }

    private var foodPicker: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 138), spacing: AppSpacing.sm)], spacing: AppSpacing.sm) {
            ForEach(foods) { food in
                BouncyButton {
                    toggle(food)
                } label: {
                    HStack(spacing: AppSpacing.xs) {
                        Text(food.emoji)
                        Text(food.name)
                            .lineLimit(1)
                    }
                    .font(.system(.subheadline, design: .rounded).weight(.bold))
                    .foregroundStyle(currentPicks.contains(food) ? AppColors.white : AppColors.cocoa)
                    .padding(.horizontal, AppSpacing.md)
                    .padding(.vertical, AppSpacing.sm)
                    .frame(maxWidth: .infinity)
                    .background(
                        currentPicks.contains(food) ? AppColors.cocoa : food.color.opacity(0.88),
                        in: Capsule()
                    )
                    .overlay {
                        Capsule()
                            .stroke(currentPicks.contains(food) ? .white : AppColors.cocoa.opacity(0.08), lineWidth: 1.5)
                    }
                }
            }
        }
        .padding(AppSpacing.md)
        .background(food.color.opacity(0.9), in: RoundedRectangle(cornerRadius: 22, style: .continuous))
    }

    private var roulette: some View {
        ZStack {
            Circle()
                .fill(AppColors.white.opacity(0.92))
                .frame(width: 280, height: 280)
                .shadow(color: AppColors.shadow, radius: 24, y: 14)

            Circle()
                .stroke(AppColors.cocoa.opacity(0.12), lineWidth: 14)
                .frame(width: 224, height: 224)

            ForEach(Array(rouletteFoods.enumerated()), id: \.element.id) { index, food in
                Text(food.emoji)
                    .font(.system(size: 32))
                    .offset(y: -94)
                    .rotationEffect(.degrees(Double(index) * segmentAngle))
            }
            .rotationEffect(.degrees(rotation))
            .animation(.spring(response: 1.05, dampingFraction: 0.72), value: rotation)

            VStack(spacing: AppSpacing.xs) {
                Text("🎡")
                    .font(.system(size: 54))

                Text("\(rouletteFoods.count) picks")
                    .font(AppTypography.caption)
                    .foregroundStyle(AppColors.cocoaSoft)
            }

            Triangle()
                .fill(AppColors.pastelPink)
                .frame(width: 24, height: 20)
                .offset(y: -152)
        }
    }

    private func winnerCard(food: FoodItem) -> some View {
        VStack(spacing: AppSpacing.xs) {
            Text("Tonight's table pick")
                .font(AppTypography.caption)
                .foregroundStyle(AppColors.cocoaSoft)

            Text("\(food.emoji) \(food.name)")
                .font(AppTypography.title)
                .foregroundStyle(AppColors.cocoa)
        }
        .padding(AppSpacing.lg)
        .frame(maxWidth: .infinity)
        .background(AppColors.paper, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .stroke(AppColors.cocoa.opacity(0.12), lineWidth: 1)
        }
        .shadow(color: AppColors.shadow, radius: 18, y: 10)
    }

    private var currentPicks: [FoodItem] {
        playerPicks[currentPlayer] ?? []
    }

    private var rouletteFoods: [FoodItem] {
        Array(Set(playerPicks.values.flatMap { $0 }))
    }

    private var segmentAngle: Double {
        360 / Double(max(rouletteFoods.count, 1))
    }

    private func startPicking() {
        playerPicks = [:]
        currentPlayer = 1
        winner = nil
        rotation = 0
        phase = .picking
    }

    private func toggle(_ food: FoodItem) {
        var picks = currentPicks
        if picks.contains(food) {
            picks.removeAll { $0.id == food.id }
        } else {
            picks.append(food)
        }
        playerPicks[currentPlayer] = picks
    }

    private func nextPlayer() {
        if currentPlayer < playerCount {
            currentPlayer += 1
        } else {
            phase = .roulette
        }
    }

    private func spinRoulette() {
        guard rouletteFoods.count >= 2, !isSpinning else { return }
        isSpinning = true
        winner = nil

        let target = rouletteFoods.randomElement()
        let extraTurns = Double(Int.random(in: 4...7)) * 360

        withAnimation(.spring(response: 1.1, dampingFraction: 0.72)) {
            rotation += extraTurns + Double.random(in: 60...320)
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.05) {
            withAnimation(.spring(response: 0.44, dampingFraction: 0.64)) {
                winner = target
                isSpinning = false
            }
        }
    }

    private func reset() {
        playerPicks = [:]
        currentPlayer = 1
        winner = nil
        rotation = 0
        phase = .setup
    }
}

private enum GroupPhase {
    case setup
    case picking
    case roulette
}

private struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.closeSubpath()
        return path
    }
}

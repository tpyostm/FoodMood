import SwiftUI

struct ModeCard: View {
    let mode: GameMode
    let action: () -> Void

    var body: some View {
        BouncyButton(action: action) {
            HStack(spacing: AppSpacing.md) {
                ZStack {
                    Circle()
                        .fill(AppColors.paper.opacity(0.72))
                        .frame(width: 58, height: 58)

                    Image(systemName: mode.icon)
                        .font(.system(size: 22, weight: .bold))
                        .foregroundStyle(AppColors.cocoa)
                }

                VStack(alignment: .leading, spacing: AppSpacing.xs) {
                    HStack(spacing: AppSpacing.xs) {
                        Image(systemName: mode.icon)
                            .font(.subheadline.weight(.bold))

                        Text(mode.title)
                            .font(AppTypography.headline)
                    }

                    Text(mode.thaiTitle)
                        .font(.system(.title3, design: .rounded).weight(.heavy))

                    Text(mode.description)
                        .font(AppTypography.body)
                        .foregroundStyle(AppColors.cocoaSoft)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: AppSpacing.sm)

                Image(systemName: "chevron.right.circle.fill")
                    .font(.title2)
                    .foregroundStyle(AppColors.cocoa.opacity(0.62))
            }
            .foregroundStyle(AppColors.cocoa)
            .padding(AppSpacing.md)
            .background(
                RoundedRectangle(cornerRadius: 30, style: .continuous)
                    .fill(mode.background)
            )
            .overlay(alignment: .leading) {
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .fill(AppColors.paper.opacity(0.64))
                    .frame(width: 7)
                    .padding(.vertical, 20)
                    .padding(.leading, 10)
            }
            .overlay {
                RoundedRectangle(cornerRadius: 30, style: .continuous)
                    .stroke(AppColors.cocoa.opacity(0.08), lineWidth: 1)
            }
            .shadow(color: AppColors.shadow, radius: 18, y: 10)
        }
    }
}

#Preview {
    VStack(spacing: AppSpacing.md) {
        ModeCard(mode: .solo, action: {})
        ModeCard(mode: .couple, action: {})
        ModeCard(mode: .group, action: {})
    }
    .padding()
    .background(AppColors.cream)
}

import SwiftUI

struct EditorialFoodScene: View {
    var body: some View {
        ZStack {
            ForEach(0..<4) { index in
                Circle()
                    .stroke(AppColors.cocoa.opacity(0.06), lineWidth: 1)
                    .frame(width: 130 + CGFloat(index * 44))
            }

            VStack(spacing: 14) {
                Capsule()
                    .fill(AppColors.cocoa)
                    .frame(width: 128, height: 22)
                    .overlay {
                        Text("FOOD MOOD")
                            .font(.system(size: 9, weight: .bold, design: .rounded))
                            .foregroundStyle(AppColors.white)
                    }

                HStack(alignment: .bottom, spacing: 22) {
                    VStack(alignment: .leading, spacing: 16) {
                        checkRow(width: 54)
                        checkRow(width: 74)
                        checkRow(width: 46)
                    }

                    character
                }
            }
        }
        .frame(height: 268)
        .background(AppColors.paper, in: RoundedRectangle(cornerRadius: 32, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 32, style: .continuous)
                .stroke(AppColors.cocoa.opacity(0.1), lineWidth: 1)
        }
        .shadow(color: AppColors.shadow, radius: 24, y: 14)
    }

    private func checkRow(width: CGFloat) -> some View {
        HStack(spacing: 8) {
            Image(systemName: "checkmark")
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(AppColors.cocoa)

            Rectangle()
                .fill(AppColors.cocoa.opacity(0.16))
                .frame(width: width, height: 2)
        }
    }

    private var character: some View {
        VStack(spacing: 0) {
            Circle()
                .fill(AppColors.butter)
                .frame(width: 44, height: 44)
                .overlay {
                    Circle().stroke(AppColors.cocoa, lineWidth: 2)
                }
                .overlay(alignment: .top) {
                    Capsule()
                        .fill(AppColors.pastelPink)
                        .frame(width: 44, height: 18)
                        .offset(y: -4)
                }

            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(AppColors.mint.opacity(0.62))
                .frame(width: 68, height: 96)
                .overlay {
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(AppColors.cocoa, lineWidth: 2)
                }
        }
    }
}

#Preview {
    EditorialFoodScene()
        .padding()
        .background(AppColors.cream)
}

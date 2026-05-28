import SwiftUI

struct BouncyButton<Label: View>: View {
    let action: () -> Void
    @ViewBuilder let label: () -> Label

    @State private var isPressed = false
    @State private var isHovering = false

    init(action: @escaping () -> Void, @ViewBuilder label: @escaping () -> Label) {
        self.action = action
        self.label = label
    }

    var body: some View {
        Button {
            withAnimation(.spring(response: 0.24, dampingFraction: 0.54)) {
                isPressed = true
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.08) {
                withAnimation(.spring(response: 0.34, dampingFraction: 0.46)) {
                    isPressed = false
                }
                action()
            }
        } label: {
            label()
                .scaleEffect(isPressed ? 0.96 : (isHovering ? 1.015 : 1))
                .brightness(isHovering ? 0.018 : 0)
                .shadow(color: AppColors.shadow.opacity(isHovering ? 0.95 : 0), radius: isHovering ? 10 : 0, y: isHovering ? 6 : 0)
                .rotationEffect(.degrees(isPressed ? -0.45 : 0))
                .animation(.spring(response: 0.28, dampingFraction: 0.68), value: isPressed)
                .animation(.easeOut(duration: 0.16), value: isHovering)
        }
        .buttonStyle(.plain)
        .onHover { hovering in
            isHovering = hovering
        }
        .sensoryFeedback(.impact(weight: .light), trigger: isPressed)
    }
}

#Preview {
    BouncyButton(action: {}) {
        Text("Squish me")
            .font(AppTypography.headline)
            .foregroundStyle(AppColors.cocoa)
            .padding()
            .background(AppColors.butter, in: RoundedRectangle(cornerRadius: 24))
    }
    .padding()
    .background(AppColors.cream)
}

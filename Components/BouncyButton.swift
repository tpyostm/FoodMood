import SwiftUI

struct BouncyButton<Label: View>: View {
    let action: () -> Void
    @ViewBuilder let label: () -> Label

    @State private var isPressed = false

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
                .scaleEffect(isPressed ? 0.94 : 1)
                .rotationEffect(.degrees(isPressed ? -0.8 : 0))
                .animation(.spring(response: 0.28, dampingFraction: 0.52), value: isPressed)
        }
        .buttonStyle(.plain)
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

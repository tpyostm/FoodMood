import SwiftUI

struct RootView: View {
    var body: some View {
        NavigationStack {
            HomeScreen()
        }
        .tint(AppColors.cocoa)
    }
}

#Preview {
    RootView()
}


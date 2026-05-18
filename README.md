# FoodUI / FoodMood SwiftUI

SwiftUI iOS app prototype for solving "What should we eat today?" with a warm cream, dark teal, and playful accent-card visual style.

## Current Scope

- SwiftUI app entry.
- Warm playful mobile app theme and color palette.
- Bouncy / squishy button component.
- Home screen with 3 food decision modes.
- Solo random picker.
- Couple swipe-card matching flow.
- Group player-count setup, per-player picking flow, and roulette result.
- Mock food menu data.
- Browser preview prototype for quick visual review.

## Browser Preview

You can preview the UI without Xcode:

```bash
cd Preview
node server.js
```

Then open:

```text
http://127.0.0.1:3013/
```

## Suggested Xcode Setup

1. Create a new iOS App project in Xcode.
2. Choose SwiftUI.
3. Set the product name to `FoodMood`.
4. Copy these folders/files into the Xcode project:
   - `FoodMoodApp.swift`
   - `RootView.swift`
   - `AppTheme/`
   - `Models/`
   - `Data/`
   - `Components/`
   - `Screens/`
5. Make sure files are added to the app target.

## Recommended iOS Target

- iOS 17+ is recommended because `sensoryFeedback` is used in `BouncyButton`.
- If targeting iOS 16, remove the `.sensoryFeedback(...)` line from `BouncyButton.swift`.

## Architecture Notes

The app is intentionally split into:

- `AppTheme`: color, typography, spacing.
- `Models`: `FoodItem`, `FoodCategory`, `GameMode`.
- `Data`: mock food data.
- `Components`: reusable UI.
- `Screens`: screen-level SwiftUI views for Home, Solo, Couple, and Group flows.

This keeps future work easier:

- Replace `MockFoodData.foods` with real API or local persistence later.
- Add location-based restaurant suggestions inside Solo Mode.
- Add saved preferences and filters without rewriting the UI foundation.

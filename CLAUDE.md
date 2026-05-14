# CLAUDE.md

## Project Summary

This is a Flutter mobile game project for a Mahjong solitaire experience.

- Project root: `c:\Users\User\AndroidStudioProjects\Majhong`
- Framework: Flutter
- State management: `provider`
- Persistence: `shared_preferences`
- Fonts: `google_fonts`
- This folder is **not** a git repository at the moment.

Main app entry:

- `lib/main.dart`
- `lib/app/mahjong_neuro_arena_app.dart`

## Current Product Shape

The app is a Mahjong solitaire game with:

- home screen
- game screen
- result screen
- progression screen
- settings screen

The current work has focused heavily on the **game board layout** and the **3D tile rendering**.

## Architecture Overview

### App Wiring

- `lib/app/mahjong_neuro_arena_app.dart`
  - Registers providers
  - Creates `PlayerProgressController`
  - Creates `FakeLeaderboardManager`
  - Creates `GameController` via `ChangeNotifierProxyProvider2`

### Game State

- `lib/features/game/controllers/game_controller.dart`
  - Central state for a session
  - Owns board, score, countdown, selection, hints, shuffles
  - `sessionDuration = 90`
  - `startNewGame()` creates the board and starts the countdown/timer

### Board / Rules / Generation

- `lib/features/game/engine/board_generator.dart`
  - Generates the current board layout
  - Current template is a **reference-style 144-tile board**
  - If changing board shape, keep tests passing

- `lib/features/game/engine/move_validator.dart`
  - Free tile logic
  - Pair validity logic

- `lib/features/game/engine/mahjong_engine.dart`
  - Board manipulation and pair removal

### Rendering

- `lib/features/game/screens/game_screen.dart`
  - Main in-game screen
  - Uses `ArenaShell`
  - Top HUD is intentionally simple
  - Board area is padded to preserve a large empty zone above the pile

- `lib/features/game/widgets/board_view.dart`
  - Converts logical tile positions into screen positions
  - Controls overlap, stack spacing, centering, and effective tile size
  - High impact file for layout fidelity

- `lib/features/game/widgets/tile_widget.dart`
  - Most sensitive visual file right now
  - Controls 3D tile body, face, shadow, side thickness, and symbol painting
  - If the user complains about "piece style", this is the first file to inspect

- `lib/core/widgets/arena_shell.dart`
  - Shared screen shell
  - Current background is a green gradient with texture lines

## Current Visual Intent

The user wants a reference-style Mahjong look:

- green gradient background
- compact, centered pile with empty breathing room above and below
- tiles with readable 3D depth
- blocked tiles should be gray, not transparent
- active tiles should have a clean white face

Important:

- The user specifically distinguishes between:
  - symbol style on the tile
  - 3D piece shape / base / side rendering
- Recent requests have mostly been about the **3D body rendering**, especially the green base.

## High-Impact Files

Read these first before changing gameplay or visuals:

1. `lib/features/game/widgets/tile_widget.dart`
2. `lib/features/game/widgets/board_view.dart`
3. `lib/features/game/engine/board_generator.dart`
4. `lib/features/game/screens/game_screen.dart`
5. `lib/core/widgets/arena_shell.dart`

## Existing Tests

- `test/game_rules_test.dart`
  - Ensures generator still creates a 144-tile board
  - Validates blocking rules
  - Validates flower/season matching logic

- `test/game_screen_layout_test.dart`
  - Ensures the board still gets a usable full-screen area after countdown

If you change board generation, tile layout, or screen structure, run both.

## Commands

Use these commands from the project root:

```powershell
flutter analyze
flutter test
flutter build apk --debug
flutter install --debug -d emulator-5554
flutter devices
adb devices
```

## Known Constraints / Context

- The user is iterating visually from screenshots.
- They compare the result against external Mahjong references.
- They often want fidelity to a specific reference image, especially:
  - tile depth
  - side color separation
  - board spacing
  - pile silhouette

## Guidance For Future Edits

- Prefer **small targeted changes** over broad refactors.
- For visual fixes, touch `tile_widget.dart` or `board_view.dart` first.
- For pile silhouette, change `board_generator.dart` before hacking screen padding.
- Preserve provider wiring and gameplay logic unless the task explicitly concerns rules/state.
- Re-run `flutter analyze` and `flutter test` after every meaningful change.

## Quick Mental Model

If the user says:

- "the tiles look wrong" -> inspect `tile_widget.dart`
- "the pile shape is wrong" -> inspect `board_generator.dart`
- "spacing / overlap / size on screen is wrong" -> inspect `board_view.dart`
- "background / overall scene is wrong" -> inspect `arena_shell.dart`
- "countdown / navigation / HUD is wrong" -> inspect `game_screen.dart`

# SmoothScale 0.10
Captures a game window and shows it in the preview or a click-through overlay (Ctrl+Alt+X).
- Frame generation: Off, Blend, 2x, 3x, 4x.
- Smart scaling: Off, FSR 1, FSR 1 + AA. The overlay then fills the monitor, so keep the game window smaller than the screen (for example 1080p on 1440p or 4K).
- Clicks pass through at their real screen position, so menus will not line up with the enlarged picture. Turn scaling off or the overlay off for menus.
- TAC engine: sets TAC's graphics engine, CPU cores and RAM. Close TAC first; changes apply at its next start.
  The first time, pick each engine in TAC's own settings, close TAC, then click its card to save it. Right-click a card to forget it.
- Less delay: set frame generation to Off.

FSR 1 is from AMD FidelityFX (MIT licence).

Build with Visual Studio 2022 or later:

    cmake -B build
    cmake --build build --config Release
    ctest --test-dir build -C Release

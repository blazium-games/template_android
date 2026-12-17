# Review (phase 2)

## What was missing or weak

- Art: the opener was three flat ColorRects (a black strip, a grey field, a green box). Nothing said it was a phone, where the safe area is, or what the rule does.
- Feedback: Space snapped the panel to y 0 with no motion; a rejected tap did nothing visible or audible, so the rule looked like a bug. Accepting cut straight to the next scene.
- Audio: none.
- Text: no in-game explanation, no pause screen (Escape froze the scene silently), engine default font.
- The follow-on panel scene was a second green box with no hint of what to do next.

## What changed

- Mock Android status bar (`scripts/status_strip.gd`): clock label, wifi, signal and battery drawn in code. It now draws over the panel, so "under the bar" is literal.
- Dashed safe-area guide (`scripts/safe_guides.gd`): the 48 px line under the bar, 48 px side margins, and the nav bar edge, plus a mock gesture nav bar with a pill and a small legend.
- Hub colours (#231C37 base, #AD41DE accent) in StyleBoxFlat panels and the m5x7 font through `assets/ui/phone_theme.tres`.
- `PanelMark` is now a styled `Panel` with a title and body. Space slides it up with a tween; a rejected tap shakes it, flashes the status bar red, plays a reject sound and shows "Rejected: top 0 px is under the bar (needs 48)." in the `Notice` line. An accepted tap pulses the panel, plays a confirm sound and opens the panel scene 0.35 s later.
- Welcome card explaining the rule and the next step, "Made with Blazium" line, and a "Paused / Esc to resume" veil (`scripts/veil.gd`) in both scenes.
- Panel scene restyled the same way with a "Next steps" card.
- Sounds: tap, confirm, reject from obsydianx Interface SFX (trimmed, quiet by default).
- Capture driver: m5x7 outlined captions moved clear of the cards; `DEMO_NO_CAPTIONS=1` hides them for the header frame.
- New media (header, 720x1280 screenshot, 12.8 s preview with audio), README header/credits/publish sections, `assets/CREDITS.md`, `docs/.gdignore`.

## Still left

- The status bar is a mock: on a real device, read `DisplayServer.get_display_safe_area()` and feed that into `BAR` instead of the fixed 48.
- m5x7 is drawn at non-integer scales on most phone resolutions, so it is slightly soft. Swap the theme font for a smooth font if you want crisp text everywhere.
- WASD and the D-pad still do nothing; they are left for your own nodes.
- No music, by design for a blank root.

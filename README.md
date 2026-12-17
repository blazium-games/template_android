# Android

![Android](https://raw.githubusercontent.com/blazium-games/template_android/master/docs/media/header.png)

![Android screenshot](https://raw.githubusercontent.com/blazium-games/template_android/master/docs/media/screenshot.png)

[Watch the preview (MP4)](https://github.com/blazium-games/template_android/blob/master/docs/media/preview.mp4)

A blank phone root. `bar_clear(top)` rejects a top under 48, so the panel stays clear of the status bar.

Follow-on scene: `scenes/panel.tscn`.

## What you get

- A portrait 1080x1920 root that scales to any window or phone screen (canvas_items stretch, aspect kept). On desktop it opens at 540x960 so it fits the monitor.
- A mock Android status bar (clock, wifi, signal, battery), a gesture nav bar, and a dashed safe-area guide with 48 px margins.
- A sample panel just below the status bar and a welcome card that explains the rule, styled in the Hub colours with the m5x7 pixel font.
- Feedback for the rule: the panel slides, a rejected tap shakes it, flashes the status bar and plays a reject sound; an accepted tap plays a confirm sound. Escape shows a "Paused" veil.
- One rule, `bar_clear(top)`, that only lets the panel open when its top is at least 48 pixels down, clear of the bar.
- A follow-on panel scene, Autowork tests, a name check, crash reporting, and launch events already wired.

## How to play

- F or left click opens the panel scene, as long as the panel top is clear of the status bar.
- Space pulls the panel up under the status bar. After that, F and click are rejected and you stay on the opener.
- Escape pauses and resumes.
- WASD and the D-pad are mapped, but nothing in this blank root moves yet. They are ready for your own nodes.

The preview is recorded from `tools/capture/capture.tscn`, which plays the opener with scripted input and prints what the rule decided to stdout. Set `DEMO_NO_CAPTIONS=1` to record without captions.

## Where to start editing

- `scripts/rules.gd` holds the rule. Change `BAR` or add a new check here first.
- `scenes/opener.tscn` is the layout: `StatusBar`, `PanelMark`, `Notice`, `WelcomeCard`, the `Tap`/`Confirm`/`Reject` sounds, and the `SheetLens` camera.
- `assets/ui/phone_theme.tres` is the shared theme (font and text colour). `scripts/status_strip.gd`, `scripts/safe_guides.gd`, and `scripts/veil.gd` draw the status bar icons, the safe-area guide, and the pause veil.
- `scripts/presenter.gd` turns input into rule calls and changes scene.
- `scenes/panel.tscn` and `scripts/follow.gd` are the screen you land on.
- `tests/gdscript/test_loop.gd` is where a new reject gets its test.

## Open

Download the editor from [blazium.app/download](https://blazium.app/download), or install it with:

```text
blazium-cli install latest-release
```

Open this folder and press Play. The main scene is `scenes/opener.tscn`.

## Controls

WASD or the gamepad D-pad are mapped to the stride actions (unused in this blank root). Space or the south gamepad button leaps. Escape or Start pauses. F, left click, or the west gamepad button is the primary action. Primary opens the panel when the top is clear. Leap pulls the panel under the status bar.

## Tests

From this folder, with `blazium` on your PATH:

```text
blazium --headless --path . -s res://run_tests.gd
python tools/check_names.py
```

Exit code 0 on both is the pass. Crash reporting is in [docs/crash-reporting.md](docs/crash-reporting.md). How to extend this starter is in [docs/engineer.md](docs/engineer.md).

Game MCP tools: `read_android, reset_android, set_halt, exercise_android`. `exercise_*` calls one public rule method. Pass `action` and an `args` array. It is not eval. Headless Autowork does not start MCP unless you also pass `--enable-mcp`.

## Publish on Blazium Games

Games made from this starter can be published on [Blazium Games](https://blazium.games). The docs are at [docs.blazium.games](https://docs.blazium.games). Upload builds with `chauffeur`, from the `@blazium-games/cli` package. The Blazium engine and the Blazium Games store are independent: a game on the store does not have to use the engine, and the engine does not require the store.

## Credits

Fonts and sounds are CC0. See [assets/CREDITS.md](assets/CREDITS.md).

## Blazium Engine

[Blazium Engine](https://blazium.app) is the free MIT game engine. The editor belongs to it. `blazium-cli` installs editors, manages projects, remote-controls a running editor, and deploys to Steam and itch.io. Two lines ship: `blazium-dev` is the Godot 4.3+ line, and `blazium_4.8` is the Godot 4.8+ line. Hub, the crash reporter, skills, and subagents track `blazium_4.8`.

## Blazium Games

[Blazium Games](https://blazium.games) is a separate store, operated by Divine Games, Inc. It is the platform for playing and publishing games, applications, mods, and assets. A game on that store does not have to be made with the Blazium engine, and the engine does not require that store. `chauffeur` is the only upload tool for Blazium Games. Docs are at [docs.blazium.games](https://docs.blazium.games).

## Community

- Official website: [https://blazium.app/](https://blazium.app/)
- IndieDB blog: [https://www.indiedb.com/engines/blazium-engine](https://www.indiedb.com/engines/blazium-engine)
- Official community: [Discord](https://blazium.app/chat)
- Docs: [docs.blazium.app](https://docs.blazium.app)

## Platform

- Docs: [docs.blazium.app](https://docs.blazium.app) and [docs.blazium.games](https://docs.blazium.games)
- Skills: `npm install @blazium-engine/skills`
- Editor MCP: http://127.0.0.1:6506/mcp for scenes, scripts, and Autowork tools
- Game MCP: http://127.0.0.1:6507/mcp for this starter only
- CLI: [blazium-cli](https://github.com/blazium-games/blazium-cli) installs the editor. It is not the Games uploader.
- Hub: [BlaziumHub](https://github.com/blazium-games/blazium-hub) opens projects in the editor
- Launcher: [BlaziumLauncher](https://github.com/blazium-games/games_launcher) plays store games. It does not open this starter.
- Support: [blazium-games/support](https://github.com/blazium-games/support/issues). Status: [status.blazium.games](https://status.blazium.games)

Run one starter at a time. Every starter uses ports 6506 and 6507.

## Support

- Bugs in this starter: open an issue on this repository.
- Engine bugs: [blazium-games/blazium](https://github.com/blazium-games/blazium/issues).
- Store, account, or payment issues: [blazium-games/support](https://github.com/blazium-games/support/issues) or [blazium.games/support](https://blazium.games/support). Email [support@blazium.games](mailto:support@blazium.games) for account and payment problems. Do not post passwords, login codes, API keys, or payment details.
- Security reports: use the private advisory on [blazium-games/support](https://github.com/blazium-games/support/security/advisories/new). Do not open a public issue.
- Status: [status.blazium.games](https://status.blazium.games).

## License

Licensed under the MIT License. See [LICENSE](LICENSE).

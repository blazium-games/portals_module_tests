# portals_module_tests

<p align="center"><img src=".github/readme/card.png" width="100%" alt="Web portals module tests for Blazium Engine"></p>

**Web portals:** SDKs for web game portals: Poki, CrazyGames, GameDistribution, Newgrounds, YouTube, TikTok and more.

Main classes: `Poki`, `CrazyGames`, `GameDistribution`, `Newgrounds`, `YouTube`, `Telegram`.

## Watch it run

<a href="https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-portals-walkthrough.mp4"><img src=".github/readme/results.png" width="100%" alt="The Web portals tests running on Blazium 0.9.83"></a>

Recorded on 2026-12-19 with the released Blazium 0.9.83 editor for Windows (Godot 4.8 line): **19 tests, 315 checks, none failing.** [Watch the walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-portals-walkthrough.mp4) (28 s). It shows the test files, the code of one test and the real run, with nothing typed by hand.

Run the same tests yourself from this folder. The [Blazium CLI](https://blazium.app/download/cli) downloads the exact editor version and gives you its path, so you test on the same build as the recording:

```bash
blazium-cli install 0.9.83
"$(blazium-cli editors path 0.9.83)" --headless --path . -s run_tests.gd
```

In PowerShell:

```powershell
blazium-cli install 0.9.83
& (blazium-cli editors path 0.9.83) --headless --path . -s run_tests.gd
```

To try another build, install it by version number (`blazium-cli install <version>`) and pass that number to `editors path`. `blazium-cli editors` lists what you have installed.

Autowork test suite for the Blazium `portals` module.

## Supported Engine Branches

- `blazium-dev` (Blazium 4.3)
- `blazium_4.8` (Blazium 4.8)

## Test Coverage

| Test Suite | Coverage Area |
| --- | --- |
| `tests/test_portals_registration.gd` | Engine singleton & `ClassDB` registration for all 12 portals (`Betacade`, `YouTube`, `Telegram`, `Reddit`, `Newgrounds`, `CrazyGames`, `Poki`, `Meta`, `GameDistribution`, `WeChat`, `Douyin`, `TikTok`), `is_on_host()` off-portal check, common signals (`paused`, `resumed`, `unavailable`, `result`), portal-specific signals (`audio_enabled`, `break_done`, `replay_entered`, `replay_state`, `replay_exited`, `shown`, `hidden`, `host_error`), and host-exclusive payment method isolation |
| `tests/test_html_portals_off_host.gd` | Safe off-host invocation, default return values, `get_last_error()`, and `unavailable` signal emission for every bound method on `YouTube`, `Telegram`, `Reddit`, `Newgrounds`, `CrazyGames`, `Poki`, `Meta`, and `GameDistribution` |
| `tests/test_minigame_hosts_off_host.gd` | Safe off-host invocation, default return values, `get_last_error()`, and `unavailable` signal emission for all 19 shared `MiniGameApi` methods on `WeChat`, `Douyin`, and `TikTok`, plus `WeChat.request_midas_payment()` and `Douyin.request_game_payment()` |
| `tests/test_betacade.gd` | `Betacade` off-host `is_available()`, `is_replaying()`, `set_state()`, `event()`, `submit_score()`, `achieve()`, desktop `ConfigFile`-backed `save()` / `load()` / `remove()` round-trips, overwrite & default fallback behavior, and empty-key rejection |

## Running Locally

```bash
blazium --headless --path . -s run_tests.gd
```

With JUnit output:

```bash
blazium --headless --path . -s run_tests.gd --aw-junit=results/junit.xml
```

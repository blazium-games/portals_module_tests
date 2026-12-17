# portals_module_tests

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

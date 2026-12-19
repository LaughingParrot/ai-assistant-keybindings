# What was tested

Method: Windows "Developer: Toggle Keyboard Shortcuts Troubleshooting" log (shows which command each key resolved to) plus screenshots and the resulting file contents. Both apps got the identical `keybindings.json`.

## Conflict checks (read-only)
- VS Code default keys decoded from the app bundle (no defaults file exists on disk). Alt-key defaults are identical in both apps except `Alt+T`.
- Title-bar menu mnemonics: `Alt+F E S V G R T H`. None of the keys here opens a menu.
- Windows `RegisterHotKey` probe: none of the keys is taken. PowerToys has no Alt-only binding that clashes.
- `Alt+Shift` is unused because Windows uses it to switch input language.
- Other extensions: Claude's own keys, Jupyter, Code Runner and Live Share bindings were scanned and the clashing ones removed.

## Live results

| Check | VS Code | IDE |
|---|---|---|
| Jump keys `Alt+Q / J / X / A` (in, back, in) | pass | pass |
| `Alt+M`, `Alt+I`, `Alt+K` on Antigravity, Claude, Codex | pass | pass |
| `Ctrl+Alt+H`, `Ctrl+Alt+,`, `Ctrl+Alt+.` | pass | pass |
| Claude accept / reject a real edit (`Alt+.` / `Alt+,`) | pass | pass |
| Antigravity accept / reject a real edit | pass | pass |
| Notebook `Alt+K` / `Alt+I` on all three tabs | pass | pass |
| Keys with no meaning for an assistant do nothing | pass | pass |

## Bugs found and fixed during testing
- `Alt+W` for "new conversation" also fired VS Code's find-whole-word, so it moved to `Alt+M`.
- On the Codex tab in a notebook, `Alt+K` fell through to Claude's built-in `Alt+K`; it is now a deliberate no-op.
- Antigravity's in-editor accept/reject uses different commands from chat review; both are bound, and the in-editor one wins when its bar is visible.
- Code Runner's stop did not interrupt the process; its replacement also sends `Ctrl+C`.

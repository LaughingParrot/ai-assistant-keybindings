# One keymap for Antigravity, Claude Code and Codex

A single `keybindings.json` that drives three AI coding assistants the same way, in **VS Code** and the **Google Antigravity IDE**, in plain editors, terminals and Jupyter notebooks.

You learn one set of keys. The key picks the right assistant by looking at which chat tab is showing.

## Why use it

| Problem with the defaults | What this keymap does |
|---|---|
| Each assistant has its own, different shortcuts (`Ctrl+L`, `Alt+K`, `Ctrl+Shift+L`...) | One key per action. `Alt+M` is "new conversation" whether Antigravity, Claude or Codex is showing |
| Some defaults steal VS Code keys (`Ctrl+L`, `Ctrl+N`, `Ctrl+Shift+L`) | Those extension bindings are removed, so VS Code's own keys work again |
| Mouse needed to go to the chat and back | `Alt+Q` / `Alt+J` / `Alt+X` jump into a chat; pressing again returns to the editor, terminal or notebook you came from |
| Accept/reject differs per assistant, and moves with settings | `Alt+.` accept, `Alt+,` reject, for Antigravity (both review modes) and Claude |
| Hard combos for everyday actions | Common actions are one `Alt` key. Rare ones need `Ctrl+Alt` or `Ctrl+Alt+Shift` |
| Shortcuts that clash with menus, Windows or other extensions | Checked against VS Code defaults, the title-bar menu mnemonics, Windows hotkeys and PowerToys. Nothing uses `Alt+Shift` (it switches the input language) |

## The keys

Everything works while the chat tab is showing, and each key only fires for that assistant.

### Jump and return
| Key | Action |
|---|---|
| `Alt+Q` | Antigravity: jump in / back out |
| `Alt+J` | Claude Code: jump in / back out |
| `Alt+X` | Codex: jump in / back out |
| `Alt+A` | Whichever assistant tab is showing: jump in / back out |

Back-out returns focus to where you were: editor, terminal or notebook.

### Everyday actions
| Key | Action |
|---|---|
| `Alt+M` | New conversation |
| `Alt+I` | Select the current line and send it to the chat |
| `Alt+K` | Add the selection (or the whole file) to the chat. In the terminal, adds output or selection (Antigravity) |
| `Alt+.` | Accept the proposed changes |
| `Alt+,` | Reject the proposed changes |

### Less frequent
| Key | Action |
|---|---|
| `Ctrl+Alt+H` | Conversation history / search |
| `Ctrl+Alt+,` / `Ctrl+Alt+.` | Previous / next conversation |
| `Ctrl+Alt+Shift+X` | Codex command menu |
| `Ctrl+Alt+Shift+N` | New Codex agent panel |
| `Ctrl+Alt+Shift+R` | Claude: review session changes |

### How each assistant responds

| Key | Antigravity | Claude Code | Codex |
|---|---|---|---|
| `Alt+M` | `startNewConversation` | `newConversation` | `newChat` |
| `Alt+I` | line to chat | line to chat (cell in a notebook) | line to chat |
| `Alt+K` | file / selection to chat | `insertAtMention` / cell in a notebook | file / selection to thread |
| `Alt+.` / `Alt+,` | accept / reject all (chat review or in-editor bar) | accept / reject the proposed diff | none |
| `Ctrl+Alt+H` | search conversations | history | none |
| `Ctrl+Alt+,` / `.` | previous / next | previous / next session | none |

Codex has no accept, reject, history or previous/next command, so those keys do nothing on its tab.

## Notebooks

- Claude's "Add Cell to Chat" is on `Alt+K` and `Alt+I`.
- Codex cannot take cells, so `Alt+K` and `Alt+I` do nothing there. This is deliberate: it stops Claude's built-in `Alt+K` from firing into a hidden chat.
- Claude's notebook edits use a chat prompt with no diff: accept with `Enter`, reject with `Esc`. `Alt+.` / `Alt+,` do nothing there.
- Antigravity writes notebook edits straight to disk, so there is nothing to accept or reject.

## Install

1. Run `.\install.ps1` (backs up your current `keybindings.json`, then installs the core keymap into both apps), or copy `keybindings.json` over yours by hand.
2. Merge `settings-snippet.json` into `settings.json` in each app. This is needed for the keys to work while the terminal has focus.
3. Reload the window.

`keybindings.json` is the core keymap (83 entries). The original author's own shortcuts are kept apart in `keybindings.personal.json` (Code Runner, new file/folder, block comment, a CPH test runner on `Alt+B`, Code Runner stop on `Alt+Shift+M`). They are optional: run `.\install.ps1 -IncludePersonal` to install both files merged, or copy entries from the personal file that you want.

## Differences between the two apps

The Antigravity chat panel has a different container ID in each app (`antigravity-sidebar` in VS Code, `antigravity.agentViewContainerId` in the IDE). The `when` clauses accept both, which is why one file works in both.

## Verified

Tested live in VS Code and the Antigravity IDE (1.107.0) on Windows 11, using the keyboard troubleshooting log plus screenshots. See [TESTING.md](TESTING.md).

## Limits

- Windows only for the install script. The keymap itself uses no Windows-only keys, but Mac and Linux were not tested.
- Needs the Antigravity, Claude Code and OpenAI ChatGPT/Codex extensions. Rules for an extension you don't have are simply inert.
- Built against the extension versions installed in December 2026. Command IDs can change in later releases.

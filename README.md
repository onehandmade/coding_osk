# Coding On-Screen Keyboard

A mouse-operated on-screen keyboard for programming, written in AutoHotkey v2 (`coding_osk.ahk`, one file).

Made by Dani. Dani is *mozgássérült* (mobility-impaired) and builds accessibility tools where game and software companies don't.

--- AI warning: This program was written with the help of an AI assistant (Claude by Anthropic). AI-written code can contain mistakes, and it has not been tested on every Windows setup or every game and program. Use it at your own risk

## Requirements

- Windows
- [AutoHotkey v2](https://www.autohotkey.com/)

## Run it

Double-click `coding_osk.ahk`. The keyboard appears at the bottom of the screen, full width. To stop it, use the emergency killswitch hotkey (Ctrl+Alt+K by default) or **Exit** in the tray icon menu.

The keyboard **never takes focus**. It types into whatever window you were using before you clicked it, such as your editor.

---

## The bar

| Part | What it does |
|---|---|
| **Tabs** | Switch between Letters, Brackets, Symbols, Keywords, Snippets, Keys and Custom. If the window is narrow, **◀ ▶** arrows scroll the tabs. |
| **▼ Collapse / ▲ Expand** | Shrinks the keyboard to a thin bar so you can see your code. Clicking a tab expands it again. |
| **Snap** | Puts the keyboard back flush against the bottom edge of the screen. |
| **Settings** | Hotkeys, transparency, HUD, auto-collapse, launcher, About. |
| **Hide** | Hides the keyboard. If the launcher is on, a small **⌨ Open keyboard** button stays on screen. |
| **Modifier row** | Ctrl, Shift, Alt, Win, plus Tab, Enter, ⌫, Del, Esc, Space and the arrow keys. Always visible, even when collapsed. |

The window is resizable. It can't be maximized, and closing it with the X only hides it.

### Modifiers

Click **Ctrl**, **Shift**, **Alt** or **Win** once for a one-shot press: it applies to the next key only (`Ctrl ·1`). Click twice to **LOCK** it. Click a third time to turn it off.

Example: click **Ctrl**, then **c** on the Letters tab, to send Ctrl+C. Click **Shift**, then a letter, for a capital.

---

## Tabs

- **Letters** is a full QWERTY layout with digits.
- **Brackets** has single brackets and quotes, plus pair buttons (`()`, `[]`, `{}`, `<>`, `""`, `''`, backticks, `${}`, `/* */`, `<!-- -->`). A pair types both characters and puts the cursor between them.
- **Symbols** has operators such as `==`, `===`, `!==`, `=>`, `->`, `&&`, `||`, `??`, `+=` and `...`.
- **Keywords** has common keywords for several languages (`if`, `else`, `for`, `function`, `def`, `class`, `import`, `return`, `try`, `catch`, `async`, `await` and more). They type with a trailing space.
- **Snippets** has short templates that place the cursor inside: `if`, `for`, `while`, `function`, `arrow`, `def`, `class`, `try`, `console.log`, `print`, `import`, `from ... import`, `lambda`, comments and TODO.
- **Keys** has editing and navigation: Home, End, PgUp, PgDn, arrows, word jumps, delete word, select line, delete line, Copy, Cut, Paste, Undo, Redo, Select all, Save, Find, Replace, Comment, Autocomplete, and F2/F5/F9/F10/F11/F12.
- **Custom** has your own buttons (see below).

If your editor auto-closes brackets, pair buttons may type one character too many. Use the single bracket buttons in that case.

---

## Custom buttons

Open the **Custom** tab:

- **+ Add** asks for a short label, then the text to type. In the text, write `\n` for a new line and `<CURSOR>` where the cursor should end up.
- **− Remove** asks for the label of the button to delete.

Custom buttons are saved in `coding_osk.ini` next to the script, in the `[Custom]` section. A label can't contain `=`.

---

## Settings

Click **Settings** (or use the tray menu):

- **Hotkeys:** click a box, then press the keys you want. The killswitch can't be left empty, and two actions can't share the same hotkey.
- **Keyboard transparency:** 100%, 92%, 80%, 67% or 51%.
- **Show HUD overlay.**
- **Auto-collapse after each key:** the keyboard shrinks again after every tap, so your code stays visible.
- **Show a small 'Open keyboard' button while hidden.**
- **Show the About button on the keyboard bar** (off by default). The About window is always available from the **About** button in Settings.

All settings are saved in `coding_osk.ini`.

---

## Hotkeys (defaults)

| Hotkey | Action |
|---|---|
| Ctrl+Alt+O | Show / hide the keyboard |
| Ctrl+Alt+E | Collapse / expand |
| Ctrl+Alt+H | Show / hide the HUD |
| Ctrl+Alt+R | Release / reset all modifiers |
| **Ctrl+Alt+K** | **Emergency killswitch**: releases any held keys and exits |

You can change all of them in Settings.

---

## HUD

A small overlay at the top of the screen, always on top and click-through. It shows whether the keyboard is on, mini or hidden, which modifiers are active, the last key you pressed, and the killswitch hotkey.

---

## Safety

When the script exits, by killswitch, tray Exit or crash handler, it releases Ctrl, Shift, Alt and Win so no key stays stuck down.

## Files

| File | Purpose |
|---|---|
| `coding_osk.ahk` | The program (one file) |
| `coding_osk.ini` | Created automatically next to it: window, hotkey and custom button settings |

---

## Troubleshooting

- **Keyboard disappeared:** press Ctrl+Alt+O, click **⌨ Open keyboard**, or use the tray icon menu.
- **A hotkey does nothing:** another program may be using it. Pick a different one in Settings.
- **Reset everything:** close the script and delete `coding_osk.ini`.

## OSK Maker

OSK Maker v3 (`OSK_Makerv3.ahk`) has a simpler **Coding keyboard** preset based on this one. It can be exported as its own `.ahk` or `.exe`. See `README_OSK_Maker.md`.

# Coding On-Screen Keyboard

**Version 2**

A mouse-operated on-screen keyboard for programming, written in AutoHotkey v2 

Made by Dani. Dani is *mozgássérült* (mobility-impaired) and builds accessibility tools where game and software companies don't.

---

## AI notice

This program was written with the help of an AI (Claude, by Anthropic). The code was checked by reading it and with automatic syntax checks, but it was not run on a real Windows machine by the AI, so it may contain bugs. Please test it before you rely on it. If something goes wrong, use the emergency killswitch hotkey (Ctrl+Alt+K by default) and report the error message.

---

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
| **Lang: ...** | Switches the programming language of the **Keywords** and **Snippets** tabs. Each click goes to the next language (see below). |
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
- **Keywords** has the common keywords of the current language. They type with a trailing space.
- **Snippets** has short templates of the current language that place the cursor inside, for example `if (|) {}` or `def |():`.
- **Keys** has editing and navigation: Home, End, PgUp, PgDn, arrows, word jumps, delete word, select line, delete line, Copy, Cut, Paste, Undo, Redo, Select all, Save, Find, Replace, Comment, Autocomplete, and F2/F5/F9/F10/F11/F12.
- **Custom** has your own buttons (see below).

If your editor auto-closes brackets, pair buttons may type one character too many. Use the single bracket buttons in that case.

---

## Programming languages

The **Keywords** and **Snippets** tabs follow the current language. Click the **Lang** button on the bar to go to the next one, or pick one directly in **Settings**. The choice is remembered.

| Language | Examples of what it has |
|---|---|
| General | the mixed keyword and snippet set from earlier versions (JavaScript and Python together) |
| Python | `def`, `class`, `with open`, list comprehension, `__init__`, `if __name__ == "__main__":` |
| AutoHotkey | `#Requires AutoHotkey v2.0`, `Send`, `MsgBox`, `Hotkey`, `SetTimer`, `Gui`, `Map`, `for k, v in` |
| JavaScript | `const`, arrow functions, `async`, `.map`, `.filter`, `fetch`, `console.log`, `import` |
| C/C++ | `#include`, `main`, `printf`, `std::cout`, `std::vector`, `struct`, `template` |
| C# | `using`, `namespace`, `Main`, `foreach`, `Console.WriteLine`, `prop` |
| Java | `main`, `System.out.println`, `for each`, `ArrayList`, `@Override` |
| Rust | `fn`, `let mut`, `match`, `impl`, `println!`, `vec!`, `#[derive()]` |
| Go | `func`, `if err != nil`, `range`, `fmt.Println`, `go`, `defer` |
| Lua | `function`, `local`, `pairs`, `ipairs`, `require` |
| SQL | `SELECT`, `INSERT INTO`, `UPDATE`, `JOIN`, `GROUP BY`, `ORDER BY` |
| HTML/CSS | tags such as `<div>` and `<a>`, and properties such as `color:` and `display: flex;` |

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
- **Programming language** for the Keywords and Snippets tabs.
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

## What's new

**Version 2**
- Programming languages: the **Lang** button and a Settings drop-down switch the Keywords and Snippets tabs between General, Python, AutoHotkey, JavaScript, C/C++, C#, Java, Rust, Go, Lua, SQL and HTML/CSS.
- A **Collapse / Expand** button, so you can see your code.
- A **Settings** window with customizable hotkeys, transparency, HUD, auto-collapse and the launcher; the About button moved into Settings (it can be shown on the bar again).
- A small **⌨ Open keyboard** button while the keyboard is hidden, and **◀ ▶** arrows when there are too many tabs.
- An AI notice in the About window.

**Version 1**
- The first version: tabs, one-shot and locked modifiers, snippets, custom buttons, the HUD and the emergency killswitch.

## OSK Maker

OSK Maker v4 (`OSK_Makerv4.ahk`) has a **Coding keyboard** preset that follows this keyboard: the same bar and features, with one tab per programming language instead of the Keywords and Snippets tabs (Letters, Brackets, Symbols, Python, AutoHotkey, JavaScript, C/C++, C#, Java, Rust, Go, Lua, SQL, HTML/CSS, Keys, Custom), a pinned row for Tab, Enter, Backspace and the arrows, Collapse / Expand, a Settings window with customizable hotkeys, a HUD, an "Open keyboard" button, auto-collapse and an emergency killswitch. It can be exported as its own `.ahk` or `.exe`, and you can edit its keys in the editor first. See `README_OSK_Maker.md`.

The differences: the exported keyboard does not remember which tab was open, the sticky Ctrl, Shift and Alt buttons replace the Ctrl, Shift, Alt and Win modifier row, and its Custom tab and settings are saved in an `.ini` file named after the exported script.

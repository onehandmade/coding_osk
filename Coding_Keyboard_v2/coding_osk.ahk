#Requires AutoHotkey v2.0
#SingleInstance Force
DetectHiddenWindows True

; ============================================================================
;  Coding On-Screen Keyboard  (AutoHotkey v2)   -   Version 2
;  Made by Dani - an accessibility tool for coding with the mouse only.
;  AI notice: written with the help of an AI (Claude, by Anthropic); it may contain bugs.
;
;  - Resizable, semi-transparent bar docked at the bottom of the screen
;  - COLLAPSE button: shrinks to a thin bar (tabs + modifiers + essential keys)
;    so you can see your code; click a tab or "Expand" to open it again
;  - When hidden, a small "Open keyboard" button stays on screen (optional)
;  - Never steals focus: it types into whatever window was active before
;  - Tabs: Letters, Brackets, Symbols, Keywords, Snippets, Keys, Custom
;  - Languages: the Lang button (or Settings) switches the Keywords and Snippets tabs between
;    General, Python, AutoHotkey, JavaScript, C/C++, C#, Java, Rust, Go, Lua, SQL and HTML/CSS
;  - Sticky modifiers: click once = one-shot, twice = LOCK, third = off
;  - Floating HUD overlay (click-through) showing live status
;  - Settings window: customizable hotkeys, transparency, HUD, auto-collapse,
;    and About (everything is saved in coding_osk.ini)
;
;  Default hotkeys (all changeable in Settings):
;    Ctrl+Alt+O  show / hide the keyboard
;    Ctrl+Alt+E  collapse / expand
;    Ctrl+Alt+H  show / hide the HUD
;    Ctrl+Alt+R  release / reset all modifiers
;    Ctrl+Alt+K  EMERGENCY KILLSWITCH (releases keys and exits)
; ============================================================================

APP  := "Coding On-Screen Keyboard"
APP_VERSION := "2"
INI  := A_ScriptDir "\coding_osk.ini"
MARK := "¤"   ; cursor marker used inside snippets
COLLAPSED_CH := 75   ; client height of the collapsed bar

TABS    := ["Letters", "Brackets", "Symbols", "Keywords", "Snippets", "Keys", "Custom"]
OPACITY := [255, 235, 205, 170, 130]
OPACITY_LABELS := ["100%", "92%", "80%", "67%", "51%"]

; Keywords and snippets per programming language (¤ = where the cursor ends up)
LANG_ORDER := ["General", "Python", "AutoHotkey", "JavaScript", "C/C++", "C#", "Java", "Rust", "Go", "Lua", "SQL", "HTML/CSS"]
LANGS := Map()
LANGS["General"] := Map(
    "kw", ["if", "else", "elif", "for", "while", "function", "return", "class", "import", "from", "const", "let", "var", "def", "true", "false", "null", "None", "True", "False", "self", "this", "try", "catch", "except", "finally", "switch", "case", "break", "continue", "new", "async", "await", "print", "lambda", "in", "not", "and", "or", "is", "with", "as", "pass", "public", "private", "static", "void", "int", "string", "bool"],
    "sn", [
        ["if", "if (¤) {}"],
        ["else", "else {¤}"],
        ["for", "for (let i = 0`; i < ¤`; i++) {}"],
        ["for py", "for i in range(¤):"],
        ["while", "while (¤) {}"],
        ["function", "function ¤() {}"],
        ["arrow", "const ¤ = () => {}"],
        ["def", "def ¤():"],
        ["class py", "class ¤:"],
        ["class js", "class ¤ {}"],
        ["try", "try {¤} catch (e) {}"],
        ["log", "console.log(¤)`;"],
        ["print", "print(¤)"],
        ["import", "import ¤"],
        ["from", "from ¤ import "],
        ["main", "if __name__ == `"__main__`":"],
        ["lambda", "lambda ¤: "],
        ["f-string", "f`"¤`""],
        ["// ", "// ¤"],
        ["# ", "# ¤"],
        ["TODO", "// TODO: ¤"],
        ["MsgBox", "MsgBox(¤)"],
        ["#include", "#include <¤>"],
        ["return", "return ¤`;"]
    ])
LANGS["Python"] := Map(
    "kw", ["def", "class", "if", "elif", "else", "for", "while", "return", "import", "from", "as", "with", "try", "except", "finally", "raise", "lambda", "yield", "pass", "break", "continue", "in", "not", "and", "or", "is", "None", "True", "False", "self", "async", "await", "del", "global", "assert"],
    "sn", [
        ["def", "def ¤():"],
        ["__init__", "def __init__(self¤):"],
        ["class", "class ¤:"],
        ["if", "if ¤:"],
        ["elif", "elif ¤:"],
        ["else", "else:"],
        ["for range", "for i in range(¤):"],
        ["for in", "for item in ¤:"],
        ["while", "while ¤:"],
        ["except", "except Exception as e:"],
        ["with open", "with open(¤) as f:"],
        ["import", "import ¤"],
        ["from", "from ¤ import "],
        ["print", "print(¤)"],
        ["f-string", "f`"¤`""],
        ["lambda", "lambda ¤: "],
        ["list comp", "[x for x in ¤]"],
        ["main", "if __name__ == `"__main__`":"],
        ["self.", "self.¤"],
        ["return", "return ¤"],
        ["len", "len(¤)"],
        ["range", "range(¤)"],
        ["input", "input(¤)"],
        ["#", "# ¤"],
        ["`"`"`"", "`"`"`"¤`"`"`""]
    ])
LANGS["AutoHotkey"] := Map(
    "kw", ["if", "else", "for", "while", "loop", "until", "return", "break", "continue", "try", "catch", "finally", "throw", "global", "local", "static", "class", "extends", "switch", "case", "default", "not", "and", "or", "in", "is", "unset", "true", "false", "Send", "SendText", "Click", "MsgBox", "Sleep", "Hotkey", "SetTimer", "ExitApp", "WinActivate", "WinExist", "MouseMove", "Run", "IniRead", "IniWrite"],
    "sn", [
        ["#Requires", "#Requires AutoHotkey v2.0"],
        ["if", "if (¤) {}"],
        ["else", "else {¤}"],
        ["for in", "for item in ¤ {}"],
        ["for k,v", "for k, v in ¤ {}"],
        ["while", "while (¤) {}"],
        ["Loop", "Loop ¤ {}"],
        ["try", "try {¤} catch as err {}"],
        ["function", "¤() {}"],
        ["class", "class ¤ {}"],
        ["return", "return ¤"],
        ["MsgBox", "MsgBox(¤)"],
        ["Send", "Send(¤)"],
        ["SendText", "SendText(¤)"],
        ["Sleep", "Sleep(¤)"],
        ["Hotkey", "Hotkey(`"¤`", )"],
        ["SetTimer", "SetTimer(¤, 100)"],
        ["Gui", "MyGui := Gui(, `"¤`")"],
        ["Map", "Map(¤)"],
        ["Click", "Click(¤)"],
        ["hotkey ::", "^!¤::"],
        ["`; comment", "`; ¤"],
        ["global", "global ¤"],
        [":=", ":= "]
    ])
LANGS["JavaScript"] := Map(
    "kw", ["const", "let", "var", "function", "return", "if", "else", "for", "while", "do", "switch", "case", "break", "continue", "default", "new", "this", "class", "extends", "super", "import", "export", "from", "async", "await", "try", "catch", "finally", "throw", "typeof", "instanceof", "null", "undefined", "true", "false", "of", "in"],
    "sn", [
        ["if", "if (¤) {}"],
        ["else", "else {¤}"],
        ["for", "for (let i = 0`; i < ¤`; i++) {}"],
        ["for of", "for (const x of ¤) {}"],
        ["while", "while (¤) {}"],
        ["function", "function ¤() {}"],
        ["arrow", "const ¤ = () => {}"],
        ["async fn", "async function ¤() {}"],
        ["try", "try {¤} catch (e) {}"],
        ["log", "console.log(¤)`;"],
        ["import", "import { ¤ } from ''`;"],
        ["export", "export default ¤`;"],
        ["template", "``${¤}``"],
        [".map", ".map(x => ¤)"],
        [".filter", ".filter(x => ¤)"],
        ["fetch", "await fetch(¤)"],
        ["JSON", "JSON.stringify(¤)"],
        ["Promise", "new Promise((resolve, reject) => {¤})"],
        ["// ", "// ¤"],
        ["/** */", "/** ¤ */"],
        ["class", "class ¤ {}"],
        ["return", "return ¤`;"]
    ])
LANGS["C/C++"] := Map(
    "kw", ["int", "char", "float", "double", "long", "short", "unsigned", "signed", "void", "bool", "const", "static", "struct", "enum", "union", "typedef", "if", "else", "for", "while", "do", "switch", "case", "break", "continue", "return", "sizeof", "class", "public", "private", "protected", "namespace", "template", "typename", "using", "new", "delete", "nullptr", "true", "false", "auto"],
    "sn", [
        ["#include <>", "#include <¤>"],
        ["#include `"`"", "#include `"¤`""],
        ["main", "int main() {¤}"],
        ["if", "if (¤) {}"],
        ["for", "for (int i = 0`; i < ¤`; i++) {}"],
        ["while", "while (¤) {}"],
        ["printf", "printf(`"¤\n`")`;"],
        ["cout", "std::cout << ¤ << std::endl`;"],
        ["cin", "std::cin >> ¤`;"],
        ["struct", "struct ¤ {}`;"],
        ["class", "class ¤ {}`;"],
        ["vector", "std::vector<¤> "],
        ["template", "template <typename ¤>"],
        ["using std", "using namespace std`;"],
        ["return", "return ¤`;"],
        ["// ", "// ¤"],
        ["/* */", "/* ¤ */"]
    ])
LANGS["C#"] := Map(
    "kw", ["using", "namespace", "class", "struct", "interface", "enum", "public", "private", "protected", "internal", "static", "void", "int", "string", "bool", "double", "float", "var", "new", "return", "if", "else", "for", "foreach", "while", "do", "switch", "case", "break", "continue", "try", "catch", "finally", "throw", "async", "await", "null", "true", "false", "this", "base", "override", "virtual", "abstract", "readonly", "const", "in", "out", "ref"],
    "sn", [
        ["using", "using ¤`;"],
        ["namespace", "namespace ¤ {}"],
        ["class", "class ¤ {}"],
        ["Main", "static void Main(string[] args) {¤}"],
        ["if", "if (¤) {}"],
        ["for", "for (int i = 0`; i < ¤`; i++) {}"],
        ["foreach", "foreach (var x in ¤) {}"],
        ["while", "while (¤) {}"],
        ["try", "try {¤} catch (Exception e) {}"],
        ["WriteLine", "Console.WriteLine(¤)`;"],
        ["prop", "public ¤ { get`; set`; }"],
        ["lambda", "x => ¤"],
        ["async", "public async Task ¤() {}"],
        ["return", "return ¤`;"],
        ["// ", "// ¤"],
        ["/// ", "/// <summary>¤</summary>"]
    ])
LANGS["Java"] := Map(
    "kw", ["public", "private", "protected", "static", "final", "void", "int", "long", "double", "float", "boolean", "char", "String", "class", "interface", "enum", "extends", "implements", "new", "return", "if", "else", "for", "while", "do", "switch", "case", "break", "continue", "try", "catch", "finally", "throw", "throws", "import", "package", "this", "super", "null", "true", "false", "abstract", "synchronized"],
    "sn", [
        ["main", "public static void main(String[] args) {¤}"],
        ["sout", "System.out.println(¤)`;"],
        ["if", "if (¤) {}"],
        ["for", "for (int i = 0`; i < ¤`; i++) {}"],
        ["foreach", "for (var x : ¤) {}"],
        ["while", "while (¤) {}"],
        ["try", "try {¤} catch (Exception e) {}"],
        ["class", "public class ¤ {}"],
        ["method", "public void ¤() {}"],
        ["import", "import ¤`;"],
        ["List", "List<¤> "],
        ["ArrayList", "new ArrayList<>(¤)"],
        ["@Override", "@Override"],
        ["return", "return ¤`;"],
        ["// ", "// ¤"]
    ])
LANGS["Rust"] := Map(
    "kw", ["fn", "let", "mut", "const", "static", "struct", "enum", "impl", "trait", "pub", "use", "mod", "crate", "self", "Self", "if", "else", "match", "for", "while", "loop", "in", "return", "break", "continue", "as", "ref", "move", "async", "await", "unsafe", "where", "type", "dyn", "true", "false"],
    "sn", [
        ["fn", "fn ¤() {}"],
        ["main", "fn main() {¤}"],
        ["let mut", "let mut ¤ = `;"],
        ["if", "if ¤ {}"],
        ["match", "match ¤ {}"],
        ["for", "for x in ¤ {}"],
        ["while", "while ¤ {}"],
        ["loop", "loop {¤}"],
        ["struct", "struct ¤ {}"],
        ["impl", "impl ¤ {}"],
        ["enum", "enum ¤ {}"],
        ["println", "println!(`"¤`")`;"],
        ["vec", "vec![¤]"],
        ["Some", "Some(¤)"],
        ["Ok", "Ok(¤)"],
        ["?", "?"],
        ["use", "use ¤`;"],
        ["derive", "#[derive(¤)]"],
        ["// ", "// ¤"]
    ])
LANGS["Go"] := Map(
    "kw", ["package", "import", "func", "var", "const", "type", "struct", "interface", "map", "chan", "go", "defer", "return", "if", "else", "for", "range", "switch", "case", "default", "break", "continue", "select", "fallthrough", "goto", "nil", "true", "false", "make", "new", "len", "cap", "append"],
    "sn", [
        ["func", "func ¤() {}"],
        ["main", "func main() {¤}"],
        ["if", "if ¤ {}"],
        ["if err", "if err != nil {¤}"],
        ["for", "for i := 0`; i < ¤`; i++ {}"],
        ["range", "for _, v := range ¤ {}"],
        ["switch", "switch ¤ {}"],
        ["struct", "type ¤ struct {}"],
        ["Println", "fmt.Println(¤)"],
        ["Printf", "fmt.Printf(`"¤\n`")"],
        ["import", "import `"¤`""],
        ["go", "go ¤()"],
        ["defer", "defer ¤()"],
        [":=", ":= "],
        ["make", "make(¤)"],
        ["append", "append(¤)"],
        ["// ", "// ¤"]
    ])
LANGS["Lua"] := Map(
    "kw", ["local", "function", "end", "if", "then", "else", "elseif", "for", "while", "do", "repeat", "until", "return", "break", "in", "nil", "true", "false", "and", "or", "not"],
    "sn", [
        ["function", "function ¤() end"],
        ["local", "local ¤ = "],
        ["if", "if ¤ then end"],
        ["for", "for i = 1, ¤ do end"],
        ["pairs", "for k, v in pairs(¤) do end"],
        ["ipairs", "for i, v in ipairs(¤) do end"],
        ["while", "while ¤ do end"],
        ["print", "print(¤)"],
        ["table", "{¤}"],
        ["require", "require(`"¤`")"],
        ["-- ", "-- ¤"],
        ["return", "return ¤"]
    ])
LANGS["SQL"] := Map(
    "kw", ["SELECT", "FROM", "WHERE", "INSERT", "INTO", "VALUES", "UPDATE", "SET", "DELETE", "CREATE", "TABLE", "ALTER", "DROP", "INDEX", "JOIN", "LEFT", "RIGHT", "INNER", "OUTER", "ON", "GROUP", "BY", "ORDER", "HAVING", "LIMIT", "AS", "AND", "OR", "NOT", "NULL", "IN", "LIKE", "BETWEEN", "DISTINCT", "COUNT", "SUM", "AVG", "MIN", "MAX", "UNION", "PRIMARY", "KEY", "FOREIGN", "REFERENCES"],
    "sn", [
        ["SELECT", "SELECT ¤ FROM "],
        ["SELECT *", "SELECT * FROM ¤"],
        ["WHERE", "WHERE ¤"],
        ["INSERT", "INSERT INTO ¤ () VALUES ()"],
        ["UPDATE", "UPDATE ¤ SET "],
        ["DELETE", "DELETE FROM ¤ WHERE "],
        ["CREATE", "CREATE TABLE ¤ ()"],
        ["JOIN", "JOIN ¤ ON "],
        ["GROUP BY", "GROUP BY ¤"],
        ["ORDER BY", "ORDER BY ¤"],
        ["COUNT", "COUNT(¤)"],
        ["LIMIT", "LIMIT ¤"],
        ["-- ", "-- ¤"]
    ])
LANGS["HTML/CSS"] := Map(
    "kw", ["div", "span", "p", "a", "img", "ul", "li", "h1", "h2", "h3", "button", "input", "form", "table", "tr", "td", "head", "body", "html", "script", "style", "link", "meta", "title", "color", "background", "margin", "padding", "border", "display", "flex", "grid", "position", "width", "height", "font-size"],
    "sn", [
        ["<div>", "<div>¤</div>"],
        ["<p>", "<p>¤</p>"],
        ["<a>", "<a href=`"¤`"></a>"],
        ["<img>", "<img src=`"¤`" alt=`"`">"],
        ["<ul>", "<ul><li>¤</li></ul>"],
        ["<h1>", "<h1>¤</h1>"],
        ["<button>", "<button>¤</button>"],
        ["<input>", "<input type=`"¤`">"],
        ["<form>", "<form>¤</form>"],
        ["<script>", "<script>¤</script>"],
        ["<style>", "<style>¤</style>"],
        ["<!-- -->", "<!-- ¤ -->"],
        ["class", "class=`"¤`""],
        ["id", "id=`"¤`""],
        ["style", "style=`"¤`""],
        ["{ }", "{ ¤ }"],
        ["color", "color: ¤`;"],
        ["margin", "margin: ¤`;"],
        ["padding", "padding: ¤`;"],
        ["flex", "display: flex`;¤"],
        ["background", "background: ¤`;"],
        ["font-size", "font-size: ¤`;"],
        ["border", "border: 1px solid ¤`;"],
        ["@media", "@media (max-width: ¤) {}"],
        ["/* */", "/* ¤ */"]
    ])

HK_ORDER   := ["toggle", "collapse", "hud", "reset", "kill"]
HK_LABEL   := Map("toggle", "Show / hide keyboard"
                , "collapse", "Collapse / expand"
                , "hud", "Show / hide HUD"
                , "reset", "Release / reset modifiers"
                , "kill", "EMERGENCY KILLSWITCH")
HK_DEFAULT := Map("toggle", "^!o", "collapse", "^!e", "hud", "^!h", "reset", "^!r", "kill", "^!k")
HK_FUNC    := Map("toggle", ToggleOSK, "collapse", ToggleCollapse, "hud", ToggleHud
                , "reset", ResetMods, "kill", KillSwitch)
HK    := Map()   ; current hotkey per action
HK_ON := Map()   ; hotkeys currently registered

State := Map("tab", "Letters", "tabOff", 0, "lang", "General", "opIdx", 2, "last", "-", "hudOn", true
           , "shown", true, "ready", false, "used", 0
           , "collapsed", false, "fullCH", 300, "autoCollapse", false
           , "launcher", true, "aboutBtn", false
           , "settingsOpen", false, "settingsGui", "")
Mods    := Map("Ctrl", 0, "Shift", 0, "Alt", 0, "Win", 0)
ModBtns := Map()
Pool    := []
Actions := Map()

; ---------- load saved settings ----------
for hkName in HK_ORDER
    HK[hkName] := HK_DEFAULT[hkName]
try {
    for hkName in HK_ORDER {
        v := IniRead(INI, "Hotkeys", hkName, HK_DEFAULT[hkName])
        if (v = "off")
            HK[hkName] := ""
        else if (v != "")
            HK[hkName] := v
    }
    savedTab := IniRead(INI, "Window", "Tab", "Letters")
    for tabName in TABS
        if (tabName = savedTab)
            State["tab"] := savedTab
    savedOp := Integer(IniRead(INI, "Window", "Opacity", "2"))
    if (savedOp >= 1 && savedOp <= OPACITY.Length)
        State["opIdx"] := savedOp
    savedLang := IniRead(INI, "Window", "Lang", "General")
    for langName in LANG_ORDER
        if (langName = savedLang)
            State["lang"] := savedLang
    State["collapsed"] := (IniRead(INI, "Window", "Collapsed", "0") = "1")
    State["fullCH"] := Max(190, Integer(IniRead(INI, "Window", "FullCH", "300")))
    State["hudOn"] := (IniRead(INI, "Window", "HudOn", "1") = "1")
    State["autoCollapse"] := (IniRead(INI, "Window", "AutoCollapse", "0") = "1")
    State["launcher"] := (IniRead(INI, "Window", "Launcher", "1") = "1")
    State["aboutBtn"] := (IniRead(INI, "Window", "AboutBtn", "0") = "1")
}

; ---------- main window (WS_EX_NOACTIVATE = never takes focus) ----------
G := Gui("+AlwaysOnTop +Resize +MinSize600x70 -MinimizeBox -MaximizeBox +E0x08000000", APP)
G.BackColor := "1E1F22"
G.SetFont("s11", "Segoe UI")
G.OnEvent("Size", OnSize)
G.OnEvent("Close", OnClose)

; ---------- HUD overlay (click-through, no focus, always on top) ----------
HUD := Gui("+AlwaysOnTop -Caption +ToolWindow +E0x08000020", "Coding OSK HUD")
HUD.BackColor := "101418"
HUD.SetFont("s10 cLime", "Consolas")
HudText := HUD.AddText("x10 y6 w640 h22", "")

; ---------- small launcher button, shown while the keyboard is hidden ----------
LA := Gui("+AlwaysOnTop -Caption +ToolWindow +E0x08000000", "Coding OSK launcher")
LA.SetFont("s11", "Segoe UI")
LA.AddButton("x0 y0 w150 h36", "⌨ Open keyboard").OnEvent("Click", (*) => ShowOSK())

MonitorGetWorkArea(MonitorGetPrimary(), &wL, &wT, &wR, &wB)

sw := wR - wL
sh := State["collapsed"] ? COLLAPSED_CH : 300
G.Show("x" wL " y" (wB - sh) " w" sw " h" sh " NoActivate")
State["ready"] := true
ApplyOpacity()
Render()
SnapBottom()
HUD.Show("NoActivate x" (wL + (wR - wL) // 2 - 330) " y" (wT + 6) " w660 h34")
WinSetTransparent(215, "ahk_id " HUD.Hwnd)
if !State["hudOn"]
    HUD.Hide()
UpdateHud()

; ---------- hotkeys, tray, exit handler ----------
RegisterHotkeys()

A_TrayMenu.Add()
A_TrayMenu.Add("Show / hide keyboard", (*) => ToggleOSK())
A_TrayMenu.Add("Collapse / expand", (*) => ToggleCollapse())
A_TrayMenu.Add("Show / hide HUD", (*) => ToggleHud())
A_TrayMenu.Add("Settings", (*) => ShowSettings())
A_TrayMenu.Add("About", (*) => ShowAbout())

OnExit(CleanUp)

; ============================================================================
;  Hotkeys
; ============================================================================
RegisterHotkeys() {
    for name, key in HK_ON {
        try Hotkey(key, "Off")
    }
    HK_ON.Clear()
    for name in HK_ORDER {
        key := HK[name]
        if (key = "")
            continue
        try {
            Hotkey(key, HK_FUNC[name], "On")
            HK_ON[name] := key
        } catch as e {
            MsgBox("Could not set the hotkey " key " for '" HK_LABEL[name] "'.`n" e.Message
                 , "Hotkey error", "Icon! 0x40000")
        }
    }
}

SuspendHotkeys() {
    for name, key in HK_ON {
        try Hotkey(key, "Off")
    }
}

HotkeyText(k) {
    if (k = "")
        return "(none)"
    out := ""
    while (k != "") {
        c := SubStr(k, 1, 1)
        if (c = "^") {
            out .= "Ctrl+"
        } else if (c = "!") {
            out .= "Alt+"
        } else if (c = "+") {
            out .= "Shift+"
        } else if (c = "#") {
            out .= "Win+"
        } else if (c = "<" || c = ">" || c = "*" || c = "~" || c = "$") {
            ; ignore modifier-side / option symbols
        } else {
            break
        }
        k := SubStr(k, 2)
    }
    return out k
}

; ============================================================================
;  Modal helpers (so dialogs are not hidden behind the topmost windows)
; ============================================================================
ModalBegin() {
    G.Opt("-AlwaysOnTop")
    if IsObject(State["settingsGui"])
        State["settingsGui"].Opt("-AlwaysOnTop")
}

ModalEnd() {
    G.Opt("+AlwaysOnTop")
    if IsObject(State["settingsGui"])
        State["settingsGui"].Opt("+AlwaysOnTop")
}

; ============================================================================
;  Settings window
; ============================================================================
ShowSettings(*) {
    if State["settingsOpen"]
        return
    State["settingsOpen"] := true
    SuspendHotkeys()   ; so pressing combos in the boxes doesn't trigger them

    S := Gui("+AlwaysOnTop", "Settings - " APP)
    State["settingsGui"] := S
    S.SetFont("s10", "Segoe UI")
    S.AddText("xm ym w440", "Hotkeys: click a box, then press the keys you want.")
    boxes := Map()
    for name in HK_ORDER {
        S.AddText("xm w220 y+10", HK_LABEL[name])
        boxes[name] := S.AddHotkey("x+8 yp-3 w200", HK[name])
    }
    S.AddText("xm y+16 w440", "Keyboard transparency:")
    ddl := S.AddDropDownList("xm w140 Choose" State["opIdx"], OPACITY_LABELS)
    S.AddText("xm y+14 w440", "Programming language (Keywords and Snippets tabs):")
    ddlLang := S.AddDropDownList("xm w220 Choose" LangIndex(State["lang"]), LANG_ORDER)
    cbHud := S.AddCheckbox("xm y+14 Checked" (State["hudOn"] ? 1 : 0), "Show HUD overlay")
    cbAuto := S.AddCheckbox("xm y+8 Checked" (State["autoCollapse"] ? 1 : 0)
                          , "Auto-collapse after each key (to see your code)")
    cbLaunch := S.AddCheckbox("xm y+8 Checked" (State["launcher"] ? 1 : 0)
                            , "Show a small 'Open keyboard' button while hidden")
    cbAbout := S.AddCheckbox("xm y+8 Checked" (State["aboutBtn"] ? 1 : 0)
                           , "Show the About button on the keyboard bar")
    btnSave := S.AddButton("xm y+22 w100 Default", "Save")
    btnDef := S.AddButton("x+8 w130", "Reset hotkeys")
    btnAbout := S.AddButton("x+8 w90", "About")
    btnCancel := S.AddButton("x+8 w90", "Cancel")

    CloseIt(*) {
        if !State["settingsOpen"]
            return
        State["settingsOpen"] := false
        State["settingsGui"] := ""
        S.Destroy()
        RegisterHotkeys()
    }

    ResetIt(*) {
        for name in HK_ORDER
            boxes[name].Value := HK_DEFAULT[name]
    }

    SaveIt(*) {
        newKeys := Map()
        seen := Map()
        for name in HK_ORDER {
            v := boxes[name].Value
            if (v = "" && name = "kill") {
                MsgBox("The emergency killswitch needs a hotkey.", "Settings", "Icon! 0x40000")
                return
            }
            if (v != "") {
                if seen.Has(v) {
                    MsgBox("The hotkey " HotkeyText(v) " is used twice.", "Settings", "Icon! 0x40000")
                    return
                }
                seen[v] := true
            }
            newKeys[name] := v
        }
        for name in HK_ORDER {
            HK[name] := newKeys[name]
            try IniWrite(newKeys[name] = "" ? "off" : newKeys[name], INI, "Hotkeys", name)
        }
        State["opIdx"] := ddl.Value
        if (ddlLang.Text != "" && ddlLang.Text != State["lang"]) {
            State["lang"] := ddlLang.Text
            try IniWrite(State["lang"], INI, "Window", "Lang")
        }
        ApplyOpacity()
        State["hudOn"] := cbHud.Value ? true : false
        if State["hudOn"]
            HUD.Show("NoActivate")
        else
            HUD.Hide()
        State["autoCollapse"] := cbAuto.Value ? true : false
        State["launcher"] := cbLaunch.Value ? true : false
        State["aboutBtn"] := cbAbout.Value ? true : false
        if (!State["launcher"])
            LA.Hide()
        else if (!State["shown"])
            ShowLauncher()
        try IniWrite(State["opIdx"], INI, "Window", "Opacity")
        try IniWrite(State["hudOn"] ? 1 : 0, INI, "Window", "HudOn")
        try IniWrite(State["autoCollapse"] ? 1 : 0, INI, "Window", "AutoCollapse")
        try IniWrite(State["launcher"] ? 1 : 0, INI, "Window", "Launcher")
        try IniWrite(State["aboutBtn"] ? 1 : 0, INI, "Window", "AboutBtn")
        UpdateHud()
        Render()
        CloseIt()
    }

    btnSave.OnEvent("Click", SaveIt)
    btnDef.OnEvent("Click", ResetIt)
    btnAbout.OnEvent("Click", (*) => ShowAbout())
    btnCancel.OnEvent("Click", CloseIt)
    S.OnEvent("Close", CloseIt)
    S.OnEvent("Escape", CloseIt)
    S.Show("AutoSize Center")
}

ShowAbout(*) {
    txt := APP " - version " APP_VERSION "`n`n"
         . "Made by Dani.`n"
         . "Dani is mozgássérült (mobility-impaired) and builds accessibility tools"
         . " where game and software companies don't.`n`n"
         . "Hotkeys (change them in Settings):`n"
    for name in HK_ORDER
        txt .= "  " HotkeyText(HK[name]) "  -  " HK_LABEL[name] "`n"
    txt .= "`nModifiers: click once = one-shot, twice = LOCK, third click = off."
    txt .= "`n`nAI notice: this program was written with the help of an AI (Claude, by Anthropic)"
         . " and may contain bugs. Test it before relying on it, and use the killswitch hotkey"
         . " if anything misbehaves."
    ModalBegin()
    try MsgBox(txt, "About", "Iconi 0x40000")
    finally ModalEnd()
}

TabExists(name) {
    for t in TABS
        if (t = name)
            return true
    return false
}

; ============================================================================
;  Layout / rendering
; ============================================================================
OnSize(thisGui, minMax, w, h) {
    if (minMax = 1) {
        thisGui.Restore()   ; maximizing is blocked
        return
    }
    SetTimer(Render, -100)
}

OnClose(*) {
    HideOSK()
    return 1   ; do not destroy; use the launcher button, hotkey or tray menu to bring it back
}

Render(*) {
    if !State["ready"]
        return
    G.GetClientPos(, , &cw, &ch)
    if (cw < 200 || ch < 40)
        return
    if !TabExists(State["tab"])
        State["tab"] := "Letters"

    DllCall("SendMessage", "ptr", G.Hwnd, "uint", 0x000B, "ptr", 0, "ptr", 0)   ; WM_SETREDRAW off
    try {
        State["used"] := 0
        ModBtns.Clear()
        mg := 4, gap := 3, hdrH := 30, stripH := 34

        ; --- header row: tabs (scrollable) + utility buttons ---
        total := TABS.Length
        utilW := 1.8 + 1.3 + 0.8 + 1.1 + 0.8 + (State["aboutBtn"] ? 0.9 : 0)
        availPx := cw - 2 * mg
        n := total
        while (n > 1) {
            sumW := n * 1.2 + utilW + (n < total ? 1.4 : 0)
            if ((availPx - (sumW - 1) * gap) / sumW >= 72)
                break
            n -= 1
        }
        off := Min(Max(State["tabOff"], 0), total - n)
        State["tabOff"] := off

        hdr := []
        if (n < total)
            hdr.Push(["◀", 0.7, ScrollTabs.Bind(-1)])
        Loop n {
            tabName := TABS[off + A_Index]
            hdr.Push([(tabName = State["tab"] && !State["collapsed"] ? "● " : "") tabName
                    , 1.2, SwitchTab.Bind(tabName)])
        }
        if (n < total)
            hdr.Push(["▶", 0.7, ScrollTabs.Bind(1)])
        hdr.Push(["Lang: " State["lang"], 1.8, CycleLang])
        hdr.Push([State["collapsed"] ? "▲ Expand" : "▼ Collapse", 1.3, ToggleCollapse])
        hdr.Push(["Snap", 0.8, SnapBottom])
        hdr.Push(["Settings", 1.1, ShowSettings])
        if State["aboutBtn"]
            hdr.Push(["About", 0.9, ShowAbout])
        hdr.Push(["Hide", 0.8, HideOSK])
        AddRow(hdr, mg, hdrH, cw, 0, 0)

        ; --- always-visible strip: modifiers + essential keys ---
        strip := []
        for modName in ["Ctrl", "Shift", "Alt", "Win"]
            strip.Push([ModLabel(modName), 1.3, ModClick.Bind(modName), modName])
        strip.Push(["Tab", 1.0, SendItem.Bind(["Tab", "k", "{Tab}"])])
        strip.Push(["Enter", 1.3, SendItem.Bind(["Enter", "k", "{Enter}"])])
        strip.Push(["⌫", 1.1, SendItem.Bind(["Bksp", "k", "{Backspace}"])])
        strip.Push(["Del", 1.0, SendItem.Bind(["Del", "k", "{Delete}"])])
        strip.Push(["Esc", 1.0, SendItem.Bind(["Esc", "k", "{Esc}"])])
        strip.Push(["Space", 3.0, SendItem.Bind(["Space", "t", " "])])
        strip.Push(["←", 0.8, SendItem.Bind(["Left", "k", "{Left}"])])
        strip.Push(["↑", 0.8, SendItem.Bind(["Up", "k", "{Up}"])])
        strip.Push(["↓", 0.8, SendItem.Bind(["Down", "k", "{Down}"])])
        strip.Push(["→", 0.8, SendItem.Bind(["Right", "k", "{Right}"])])
        AddRow(strip, mg + hdrH + gap, stripH, cw, 0, 0)

        ; --- body rows for the current tab (hidden while collapsed) ---
        if !State["collapsed"] {
            rows := BodyRows(cw)
            cnt := rows.Length
            bodyTop := mg + hdrH + gap + stripH + gap
            avail := ch - bodyTop - mg
            rowH := (avail - (cnt - 1) * gap) / cnt
            rowH := Min(Max(rowH, 24), 70)
            y := bodyTop
            for r in rows {
                entries := []
                for it in r.items
                    entries.Push([it[1], 1, SendItem.Bind(it)])
                AddRow(entries, y, rowH, cw, r.slots, r.indent)
                y += rowH + gap
            }
        }

        ; hide unused pooled buttons
        idx := State["used"] + 1
        while (idx <= Pool.Length) {
            Pool[idx].Visible := false
            idx += 1
        }
    } finally {
        DllCall("SendMessage", "ptr", G.Hwnd, "uint", 0x000B, "ptr", 1, "ptr", 0)   ; WM_SETREDRAW on
        DllCall("RedrawWindow", "ptr", G.Hwnd, "ptr", 0, "ptr", 0, "uint", 0x0185)
    }
}

ScrollTabs(dir, *) {
    State["tabOff"] += dir
    Render()
}

AddRow(items, y, h, cw, slots, indent) {
    mg := 4, gap := 3
    if (slots <= 0) {
        slots := 0
        for it in items
            slots += it[2]
    }
    u := (cw - 2 * mg - (slots - 1) * gap) / slots
    x := mg + indent * (u + gap)
    for it in items {
        w := it[2] * u + (it[2] - 1) * gap
        b := GetBtn()
        b.Text := StrReplace(it[1], "&", "&&")
        b.Move(Round(x), Round(y), Max(8, Round(w)), Round(h))
        b.Visible := true
        Actions[b.Hwnd] := it[3]
        if (it.Length >= 4)
            ModBtns[it[4]] := b
        x += w + gap
    }
}

GetBtn() {
    State["used"] += 1
    if (State["used"] > Pool.Length) {
        b := G.AddButton("x0 y0 w10 h10 -Tabstop")
        b.OnEvent("Click", BtnClick)
        Pool.Push(b)
    }
    return Pool[State["used"]]
}

BtnClick(ctrl, *) {
    fn := Actions[ctrl.Hwnd]
    fn()
}

; ============================================================================
;  Collapse / expand
; ============================================================================
ToggleCollapse(*) {
    SetCollapsed(!State["collapsed"])
}

SetCollapsed(flag) {
    flag := flag ? true : false
    if (flag = State["collapsed"])
        return
    G.GetClientPos(, , , &ch)
    if flag {
        State["fullCH"] := Max(190, ch)
        try IniWrite(State["fullCH"], INI, "Window", "FullCH")
        want := COLLAPSED_CH
    } else {
        want := Max(State["fullCH"], 190)
    }
    State["collapsed"] := flag
    try IniWrite(flag ? 1 : 0, INI, "Window", "Collapsed")
    ResizeClientHeight(want)
    Render()
    UpdateHud()
}

; Changes the client height of the window and keeps its bottom edge in place.
ResizeClientHeight(want) {
    target := "ahk_id " G.Hwnd
    WinGetPos(&x, &y, &w, &h, target)
    G.GetClientPos(, , , &ch)
    frame := h - ch
    bottom := y + h
    MonitorGetWorkArea(MonitorGetPrimary(), &aL, &aT, &aR, &aB)
    newOuter := want + frame
    newY := Max(aT, bottom - newOuter)
    WinMove(x, newY, w, newOuter, target)
    G.GetClientPos(, , , &ch2)
    if (Abs(ch2 - want) > 6)   ; second attempt, using the client size directly
        G.Show("NoActivate y" newY " h" want)
}

; ============================================================================
;  Tab content
; ============================================================================
BodyRows(cw) {
    tab := State["tab"]
    rows := []

    if (tab = "Letters") {
        rows.Push({items: CharItems("`` 1 2 3 4 5 6 7 8 9 0 - ="), indent: 0, slots: 13})
        rows.Push({items: CharItems("q w e r t y u i o p [ ] \"), indent: 0, slots: 13})
        row3 := [["Caps", "k", "{CapsLock}"]]
        for it in CharItems("a s d f g h j k l `; '")
            row3.Push(it)
        rows.Push({items: row3, indent: 0.5, slots: 13})
        rows.Push({items: CharItems("z x c v b n m , . /"), indent: 1.5, slots: 13})
        return rows
    }

    items := TabItems(tab)
    cols := Max(4, Floor((cw - 8) / 88))
    i := 1
    while (i <= items.Length) {
        chunk := []
        Loop Min(cols, items.Length - i + 1)
            chunk.Push(items[i + A_Index - 1])
        rows.Push({items: chunk, indent: 0, slots: cols})
        i += cols
    }
    return rows
}

CharItems(str) {
    out := []
    for c in StrSplit(str, " ")
        out.Push([c, "t", c])
    return out
}

TX(label, text) => [label, "t", text]
KY(label, keys) => [label, "k", keys]
SN(label, text) => [label, "s", text]

TabItems(tab) {
    items := []

    if (tab = "Brackets") {
        for c in ["(", ")", "[", "]", "{", "}", "<", ">", '"', "'", "``", "`;"]
            items.Push([c, "t", c])
        items.Push(SN("()", "(¤)"))
        items.Push(SN("[]", "[¤]"))
        items.Push(SN("{}", "{¤}"))
        items.Push(SN("<>", "<¤>"))
        items.Push(SN('""', '"¤"'))
        items.Push(SN("''", "'¤'"))
        items.Push(SN("`` ``", "``¤``"))
        items.Push(SN("{ }", "{ ¤ }"))
        items.Push(SN("( )", "( ¤ )"))
        items.Push(SN("${}", "${¤}"))
        items.Push(SN("/* */", "/* ¤ */"))
        items.Push(SN("<!-- -->", "<!-- ¤ -->"))
        items.Push(SN("[]=", "[¤] = "))
        items.Push(SN("() =>", "(¤) => "))
    }
    else if (tab = "Symbols") {
        for s in ["=", "==", "===", "!=", "!==", "<=", ">=", "=>", "->", "::", ":=", "+=", "-=", "*=", "/="
                , "++", "--", "&&", "||", "??", "<<", ">>", "+", "-", "*", "/", "%", "!", "?", ":", "`;"
                , ".", ",", "...", "_", "\", "|", "&", "^", "~", "@", "#", "$", "'", '"', "``", "//", "/*", "*/"]
            items.Push([s, "t", s])
    }
    else if (tab = "Keywords") {
        for kw in LANGS[State["lang"]]["kw"]
            items.Push([kw, "t", kw " "])
    }
    else if (tab = "Snippets") {
        for snip in LANGS[State["lang"]]["sn"]
            items.Push(SN(snip[1], snip[2]))
    }
    else if (tab = "Keys") {
        items.Push(KY("Esc", "{Esc}"))
        items.Push(KY("Tab", "{Tab}"))
        items.Push(KY("Shift+Tab", "+{Tab}"))
        items.Push(KY("Enter", "{Enter}"))
        items.Push(KY("⌫", "{Backspace}"))
        items.Push(KY("Del", "{Delete}"))
        items.Push(KY("Home", "{Home}"))
        items.Push(KY("End", "{End}"))
        items.Push(KY("PgUp", "{PgUp}"))
        items.Push(KY("PgDn", "{PgDn}"))
        items.Push(KY("←", "{Left}"))
        items.Push(KY("↑", "{Up}"))
        items.Push(KY("↓", "{Down}"))
        items.Push(KY("→", "{Right}"))
        items.Push(KY("Word ←", "^{Left}"))
        items.Push(KY("Word →", "^{Right}"))
        items.Push(KY("Del word", "^{Backspace}"))
        items.Push(KY("Sel line", "{Home}+{End}"))
        items.Push(KY("Del line", "{Home}+{End}{Delete}"))
        items.Push(KY("Copy", "^c"))
        items.Push(KY("Cut", "^x"))
        items.Push(KY("Paste", "^v"))
        items.Push(KY("Undo", "^z"))
        items.Push(KY("Redo", "^y"))
        items.Push(KY("Sel all", "^a"))
        items.Push(KY("Save", "^s"))
        items.Push(KY("Find", "^f"))
        items.Push(KY("Replace", "^h"))
        items.Push(KY("Comment", "^/"))
        items.Push(KY("Autocomplete", "^{Space}"))
        items.Push(KY("F2", "{F2}"))
        items.Push(KY("F5 Run", "{F5}"))
        items.Push(KY("F9", "{F9}"))
        items.Push(KY("F10", "{F10}"))
        items.Push(KY("F11", "{F11}"))
        items.Push(KY("F12", "{F12}"))
    }
    else if (tab = "Custom") {
        items.Push(["+ Add", "f", CustomAdd])
        items.Push(["− Remove", "f", CustomRemove])
        for it in LoadCustom()
            items.Push(it)
    }
    return items
}

; ============================================================================
;  Sending
; ============================================================================
SendItem(item, *) {
    label := item[1], kind := item[2], val := item[3]

    if (kind = "f") {
        val()
        return
    }

    pre := ModPrefix()
    try {
        if (kind = "t") {
            if (pre != "" && RegExMatch(val, "^[\x20-\x7E]$"))
                Send(pre "{" (val = " " ? "Space" : val) "}")
            else
                SendText(val)
        }
        else if (kind = "k") {
            Send(pre val)
        }
        else if (kind = "s") {
            p := InStr(val, MARK)
            if (p) {
                before := SubStr(val, 1, p - 1)
                after := SubStr(val, p + StrLen(MARK))
                SendText(before after)
                if (StrLen(after) > 0)
                    Send("{Left " StrLen(after) "}")
            } else {
                SendText(val)
            }
        }
    }

    ; one-shot modifiers (state 1) are consumed, locked ones (state 2) stay
    for modName in ["Ctrl", "Shift", "Alt", "Win"]
        if (Mods[modName] = 1)
            Mods[modName] := 0

    State["last"] := label
    UpdateMods()

    if (State["autoCollapse"] && !State["collapsed"])
        SetCollapsed(true)
}

ModPrefix() {
    p := ""
    if Mods["Ctrl"]
        p .= "^"
    if Mods["Shift"]
        p .= "+"
    if Mods["Alt"]
        p .= "!"
    if Mods["Win"]
        p .= "#"
    return p
}

ModLabel(modName) {
    s := Mods[modName]
    return (s = 0) ? modName : (s = 1 ? modName " ·1" : modName " LOCK")
}

ModClick(modName, *) {
    Mods[modName] := Mod(Mods[modName] + 1, 3)
    UpdateMods()
}

UpdateMods() {
    for modName, b in ModBtns
        b.Text := ModLabel(modName)
    UpdateHud()
}

ResetMods(*) {
    for modName in ["Ctrl", "Shift", "Alt", "Win"]
        Mods[modName] := 0
    ReleaseAll()
    UpdateMods()
    Render()
}

ReleaseAll() {
    try Send("{Ctrl up}{Shift up}{Alt up}{LWin up}{RWin up}")
}

; ============================================================================
;  Window / HUD actions
; ============================================================================
; Next programming language for the Keywords and Snippets tabs
CycleLang(*) {
    idx := LangIndex(State["lang"]) + 1
    if (idx > LANG_ORDER.Length)
        idx := 1
    State["lang"] := LANG_ORDER[idx]
    try IniWrite(State["lang"], INI, "Window", "Lang")
    Render()
}

LangIndex(name) {
    for i, n in LANG_ORDER {
        if (n = name)
            return i
    }
    return 1
}

SwitchTab(tabName, *) {
    State["tab"] := tabName
    try IniWrite(tabName, INI, "Window", "Tab")
    if State["collapsed"]
        SetCollapsed(false)   ; re-renders
    else
        Render()
}

SnapBottom(*) {
    target := "ahk_id " G.Hwnd
    WinGetPos(&x, &y, &w, &h, target)
    MonitorGetWorkArea(MonitorGetPrimary(), &aL, &aT, &aR, &aB)
    extra := 0
    try {
        rect := Buffer(16, 0)
        if (DllCall("dwmapi\DwmGetWindowAttribute", "ptr", G.Hwnd, "uint", 9, "ptr", rect, "uint", 16) = 0)
            extra := (y + h) - NumGet(rect, 12, "int")
    }
    G.Move(, aB - h + extra)
}

ApplyOpacity() {
    v := OPACITY[State["opIdx"]]
    if (v >= 255)
        WinSetTransparent("Off", "ahk_id " G.Hwnd)
    else
        WinSetTransparent(v, "ahk_id " G.Hwnd)
}

ToggleOSK(*) {
    if State["shown"]
        HideOSK()
    else
        ShowOSK()
}

ShowOSK(*) {
    LA.Hide()
    G.Show("NoActivate")
    State["shown"] := true
    UpdateHud()
    SetTimer(Render, -50)
}

HideOSK(*) {
    G.Hide()
    State["shown"] := false
    if State["launcher"]
        ShowLauncher()
    UpdateHud()
}

ShowLauncher() {
    LA.Show("NoActivate x" (wR - 160) " y" (wB - 46) " w150 h36")
}

ToggleHud(*) {
    State["hudOn"] := !State["hudOn"]
    try IniWrite(State["hudOn"] ? 1 : 0, INI, "Window", "HudOn")
    if State["hudOn"]
        HUD.Show("NoActivate")
    else
        HUD.Hide()
}

UpdateHud() {
    act := ""
    for modName in ["Ctrl", "Shift", "Alt", "Win"]
        if Mods[modName]
            act .= modName (Mods[modName] = 2 ? "(LOCK) " : " ")
    if (act = "")
        act := "none"
    last := State["last"]
    if (StrLen(last) > 20)
        last := SubStr(last, 1, 20) "…"
    HudText.Value := "⌨ OSK " (State["shown"] ? (State["collapsed"] ? "MINI" : "ON") : "HIDDEN")
        . "  |  Mods: " Trim(act)
        . "  |  Last: " last
        . "  |  " HotkeyText(HK["kill"]) " = KILL"
}

KillSwitch(*) {
    ReleaseAll()
    ExitApp()
}

CleanUp(reason, code) {
    try {
        if !State["collapsed"] {
            G.GetClientPos(, , , &ch)
            IniWrite(ch, INI, "Window", "FullCH")
        }
    }
    ReleaseAll()
}

; ============================================================================
;  Custom buttons (stored in coding_osk.ini, section [Custom])
; ============================================================================
LoadCustom() {
    items := []
    try {
        raw := IniRead(INI, "Custom")
    } catch {
        return items
    }
    for line in StrSplit(raw, "`n", "`r") {
        p := InStr(line, "=")
        if (p < 2)
            continue
        lbl := SubStr(line, 1, p - 1)
        txt := SubStr(line, p + 1)
        if (SubStr(txt, 1, 2) = "t:")
            txt := SubStr(txt, 3)
        txt := StrReplace(txt, "\n", "`n")
        txt := StrReplace(txt, "<CURSOR>", MARK)
        items.Push([lbl, "s", txt])
    }
    return items
}

CustomAdd(*) {
    ModalBegin()
    try {
        r1 := InputBox("Button label (short):", "Add custom button", "w340 h130")
        if (r1.Result != "OK" || r1.Value = "")
            return
        r2 := InputBox("Text to type.`nUse \n for a new line and <CURSOR> where the cursor should end up.",
                       "Add custom button", "w480 h170")
        if (r2.Result != "OK" || r2.Value = "")
            return
        lbl := StrReplace(r1.Value, "=", "-")
        IniWrite("t:" r2.Value, INI, "Custom", lbl)
    } finally {
        ModalEnd()
    }
    Render()
}

CustomRemove(*) {
    ModalBegin()
    try {
        r := InputBox("Label of the custom button to remove:", "Remove custom button", "w340 h130")
        if (r.Result != "OK" || r.Value = "")
            return
        try IniDelete(INI, "Custom", r.Value)
    } finally {
        ModalEnd()
    }
    Render()
}

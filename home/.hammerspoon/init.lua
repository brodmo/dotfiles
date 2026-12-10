require("hs.ipc").cliInstall(os.getenv("HOME") .. "/.local", true) -- `hs` command line tool; silent, since Hammerspoon ships no man page to link
hs.autoLaunch(true)

local hyper = require("hyper")
local apps = require("apps")
local keys = require("keys")
local display = require("display")
local timer = require("timer")
local mic = require("mic")
local scroll = require("scroll")

local menubar = hs.menubar.new(true, "hammerspoon") -- stable name so macOS remembers its position
menubar:setClickCallback(hs.reload)
timer.start(menubar) -- text: session clock
mic.start(menubar) -- icon: mic-off while muted, left of the text

--- APP HOTKEYS ---

hyper.bindAction("w", function() apps.open("Brave Browser") end) -- Web
hyper.bindAction("f", function() apps.open("Finder") end) -- Files
hyper.bindAction("p", function() apps.open("Zed") end) -- Programming

hyper.bindAction("a", function() apps.open("Claude") end) -- AI
hyper.bindAction("r", function() apps.open("Obsidian") end) -- Read
hyper.bindAction("s", function() apps.open("Spotify") end)
hyper.bindAction("t", function() apps.open("Ghostty") end) -- Terminal

hyper.bindAction("x", function() apps.open("Google Chrome") end) -- eXtra browser
hyper.bindAction("c", function() apps.open("Todoist") end) -- Checklist

hyper.bindAction(";", function() apps.open("System Settings") end)

--- KEYBINDS ---

hyper.bindKey("m", "left") -- Colemak-DH: m n e i sit on QWERTY h j k l
hyper.bindKey("n", "down")
hyper.bindKey("e", "up")
hyper.bindKey("i", "right")
hyper.bindKey("delete", "forwarddelete")

hyper.bindAction("u", function() scroll.step(-1) end) -- above up
hyper.bindAction("l", function() scroll.step(1) end) -- above down

hyper.bindAction("escape", function() keys.sendMediaKey("PLAY") end)
hyper.bindAction("f1", function() keys.sendMediaKey("SOUND_DOWN") end)
hyper.bindAction("f2", function() keys.sendMediaKey("SOUND_UP") end)

hyper.bindAction("d", function() keys.sendKey({ "cmd", "shift" }, "[") end) -- previous tab
hyper.bindAction("v", function() keys.sendKey({ "cmd", "shift" }, "]") end) -- next tab

hyper.bindAction("`", mic.toggle)
hs.hotkey.bind({}, "f19", mic.toggle) -- mic key on the Corne

--- DISPLAY CONTROLS ---

hyper.bindAction("j", function() display.moveToScreen({ "west", "north" }) end) -- above left
hyper.bindAction("y", function() display.moveToScreen({ "east", "south" }) end) -- above right

-- tiling on the row below arrows
hyper.bindAction("k", function() display.tileWindow("left") end)
hyper.bindAction("h", function() display.centerWindow(0.7, 0.8) end)
hyper.bindAction(",", function() display.maximizeWindow() end)
hyper.bindAction(".", function() display.tileWindow("right") end)

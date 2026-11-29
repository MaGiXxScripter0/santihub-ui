-- Демо SantiUI: все элементы, оба вида окна, уведомления, диалог, попап.
-- Сборка: bash build/santi.sh demo  →  dist/santi-demo.lua (запустить в экзекуторе).
-- Вид окна: Layout = "Sidebar" (боковое меню) или "Compact" (пилюли сверху).
local UI = require("./santi/Init")

local LAYOUT = "Sidebar"

local window = UI:CreateWindow({
	Title = "SantiHub",
	Author = "Silent Killer",
	Version = "v0.4.1",
	Icon = "shield",
	Layout = LAYOUT,
	ToggleKey = Enum.KeyCode.RightShift,
	User = { Name = "Player", Initials = "PL", Status = "Premium", Detail = "30d left" },
	-- Mascot = "rbxassetid://…", -- картинка маскота (загрузить в Roblox и вставить id)
})

local main = window:Section({ Title = "Main" })
local farm = main:Tab({ Title = "Farm", Icon = "zap", Desc = "Mission farming on autopilot. Changes apply right away.", Badge = "On" })
local teleport = main:Tab({ Title = "Teleport", Icon = "map-pin" })
local combatGroup = window:Section({ Title = "Combat" })
local combat = combatGroup:Tab({ Title = "Combat", Icon = "crosshair" })
local system = window:Section({ Title = "System" }):Tab({ Title = "Settings", Icon = "sliders-horizontal" })

-- Farm: карточки в две колонки
local auto = farm:Section({ Title = "Auto farm" })
auto:Toggle({ Title = "Auto farm", Desc = "Runs missions in a loop", Value = true, Callback = function(v)
	print("auto farm", v)
end })
auto:Toggle({ Title = "Collect keys", Desc = "Picks up keys on every map", Value = true })
auto:Toggle({ Title = "Heavy mode", Desc = "Faster, but easier to notice", Tooltip = "Use it on an alt account" })

local move = farm:Section({ Title = "Movement" })
move:Slider({ Title = "Walk speed", Value = { Min = 16, Max = 60, Default = 24 } })
move:Dropdown({ Title = "Move profile", Values = { "Loose", "Normal", "Strict", { Title = "Legit", Locked = true } }, Value = "Normal" })
move:Keybind({ Title = "Toggle menu", Value = "RightShift" })

local status = farm:Section({ Title = "Session", Side = "Wide" })
local progress = status:ProgressBar({ Title = "Mission progress", Value = 64 })
status:ProgressBar({ Title = "Loading map", Indeterminate = true, IndeterminateText = "Indeterminate" })

-- Combat
local aim = combat:Section({ Title = "Silent aim" })
aim:Toggle({ Title = "Enabled", Value = true })
aim:Checkbox({ Title = "Wall check", Value = true })
aim:Checkbox({ Title = "Team check" })
aim:Slider({ Title = "FOV radius", Value = { Min = 30, Max = 300, Default = 120 }, Suffix = " px" })
local locked = aim:Toggle({ Title = "Prediction", Desc = "Premium feature" })
locked:Lock("Premium only")

local visuals = combat:Section({ Title = "Visuals" })
visuals:Dropdown({ Title = "ESP targets", Multi = true, Values = { "Players", "Keys", "Cameras", "Exits" }, Value = { "Players", "Keys", "Exits" } })
visuals:Colorpicker({ Title = "ESP color", Default = Color3.fromHex("#3360ff"), Transparency = 0 })

-- Teleport: кнопки-строки
teleport:Button({ Title = "Teleport to exit", Desc = "Uses the current move profile", Icon = "map-pin", Callback = function()
	UI:Notify({ Title = "Teleported", Content = "You are at the exit.", Type = "Success" })
end })
teleport:Button({ Title = "Rejoin server", RightIcon = "refresh-cw" })

-- Settings
local about = system:Section({ Title = "About" })
about:Paragraph({
	Title = "Welcome to SantiHub",
	Desc = "Your settings save to the active profile. Join the Discord for updates and key help.",
	Tags = { { Title = "New", Color = "Accent" }, { Title = "Premium", Color = "Accent2" }, { Title = "Beta", Color = "Warning" }, "v0.4.1" },
	Buttons = {
		{ Title = "Copy Discord", Variant = "Secondary" },
		{ Title = "Open changelog", Variant = "Primary", Callback = function()
			window:Dialog({ Title = "Changelog", Content = "0.4.1 — new UI library.", Icon = "sparkles" })
		end },
	},
})
local profile = system:Section({ Title = "Profile" })
profile:Input({ Title = "Config name", Value = "Default" })
profile:Input({ Title = "Webhook URL", Placeholder = "https://discord.com/api/webhooks/…", Icon = "link" })
profile:Textarea({ Title = "Notes", Placeholder = "Anything you want to remember about this config" })
profile:Code({ Title = "loader.lua", Code = 'loadstring(game:HttpGet("https://example.com/loader.lua"))()' })

window:SetStatus("Connected")

task.spawn(function()
	for value = 64, 100, 4 do
		task.wait(0.5)
		progress:Set(value)
	end
	UI:Notify({ Title = "Config saved", Content = "Profile “Default” is now active.", Type = "Success" })
	UI:Notify({ Title = "Update available", Content = "SantiHub 0.4.2 fixes teleport on new maps.", Type = "Info", Buttons = {
		{ Title = "Later" },
		{ Title = "Reload", Variant = "Primary" },
	} })
end)

return window

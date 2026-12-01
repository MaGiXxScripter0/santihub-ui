-- SantiUI — UI-библиотека SantiHub для Roblox (стиль SantiAuth).
-- Публичный API повторяет WindUI там, где им пользуется хаб: CreateWindow → Tab → Section →
-- Toggle/Slider/Dropdown/Input/Button/Paragraph/…, Notify, Popup, SetTheme.
--
--   local UI = loadstring(game:HttpGet("https://raw.githubusercontent.com/MaGiXxScripter0/santihub-ui/main/loader.lua"))()
--   local window = UI:CreateWindow({ Title = "SantiHub", Author = "Silent Killer", Layout = "Sidebar" })
--   local farm = window:Tab({ Title = "Farm", Icon = "zap" })
--   farm:Section({ Title = "Auto farm" }):Toggle({ Title = "Enabled", Callback = print })
local Theme = require("./core/Theme")
local Icons = require("./core/Icons")
local Class = require("./core/Class")
local Window = require("./window/Window")
local Notifications = require("./overlays/Notifications")
local Popup = require("./overlays/Popup")
local KeySystem = require("./overlays/KeySystem")

local SantiUI = {}
SantiUI.Version = "0.2.1"
SantiUI.Windows = {} :: { any }

-- для расширения: свои элементы, темы, иконки
SantiUI.Class = Class
SantiUI.Theme = Theme
SantiUI.Icons = Icons
SantiUI.Layouts = Window.Layouts

-- «Dark» — имя темы по умолчанию в WindUI; у нас это Santi
Theme.Themes.Dark = Theme.Themes.Santi

-- Окно. Config.KeySystem — сначала экран ключа; закрыли без ключа — окна не будет (nil).
function SantiUI:CreateWindow(config: { [string]: any })
	config = config or {}
	if config.Theme then
		Theme.Set(config.Theme)
	end
	if config.KeySystem then
		local key = self:KeySystem(config.KeySystem)
		if not key then
			return nil
		end
		config.Key = key
	end
	local window = Window.new(self, config)
	table.insert(self.Windows, window)
	return window
end

function SantiUI:_removeWindow(window: any)
	local index = table.find(self.Windows, window)
	if index then
		table.remove(self.Windows, index)
	end
end

function SantiUI:Notify(config: { [string]: any })
	if not self._notifications or self._notifications.Destroyed then
		self._notifications = Notifications.new()
	end
	return self._notifications:Notify(config or {})
end

function SantiUI:Popup(config: { [string]: any })
	return Popup.new(config or {})
end

-- Экран ключа. Сохранённый ключ сначала проверяется молча; возвращает ключ или nil.
function SantiUI:KeySystem(config: { [string]: any }): string?
	if config.SaveKey ~= false and config.Validate then
		local saved = KeySystem.ReadSavedKey(config.File or "santiui/key.txt")
		if saved then
			local ok, valid = pcall(config.Validate, saved)
			if ok and valid then
				return saved
			end
		end
	end
	return KeySystem.new(config, self):Wait()
end

function SantiUI:SetTheme(name: string): boolean
	return Theme.Set(name)
end

function SantiUI:AddTheme(theme: { [string]: any })
	return Theme.Add(theme)
end

function SantiUI:GetThemes(): { string }
	return Theme.List()
end

function SantiUI:GetCurrentTheme(): string
	return Theme.Get()
end

function SantiUI:AddIcons(map: { [string]: string | number })
	Icons.Add(map)
end

-- Убрать всё: окна и уведомления.
function SantiUI:Destroy()
	for _, window in table.clone(self.Windows) do
		window:Destroy()
	end
	if self._notifications then
		self._notifications:Destroy()
		self._notifications = nil
	end
end

return SantiUI

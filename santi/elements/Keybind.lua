-- Клавиша: плашка с названием клавиши; клик — «Press a key…», следующее нажатие сохраняется.
-- Config: Value (имя KeyCode или Enum.KeyCode), CanChange (true). Колбэк — при нажатии клавиши в игре,
-- ChangedCallback — когда клавишу переназначили. API: Value (строка), :Set(key).
local Class = require("../core/Class")
local Element = require("./Element")
local Create = require("../core/Create")
local Services = require("../core/Services")
local Theme = require("../core/Theme")
local Tokens = require("../core/Tokens")

local UserInputService = Services.UserInputService

local Keybind = Class.extend(Element, "Keybind")
Keybind.Kind = "Keybind"

local mouseNames = {
	[Enum.UserInputType.MouseButton1] = "MouseButton1",
	[Enum.UserInputType.MouseButton2] = "MouseButton2",
	[Enum.UserInputType.MouseButton3] = "MouseButton3",
}

local function keyName(key: any): string
	if typeof(key) == "EnumItem" then
		return key.Name
	end
	return tostring(key or "None")
end

function Keybind:init(container, config)
	self.Value = keyName(config.Value or config.Default or "None")
	self.Listening = false
	Element.init(self, container, config)
end

function Keybind:Build()
	self:BuildRow({ Interactive = true })

	local pill = Create.New("Frame", {
		Name = "Key",
		Size = UDim2.fromOffset(0, 26),
		AutomaticSize = Enum.AutomaticSize.X,
		Theme = { BackgroundColor3 = "Surface" },
		Parent = self.Slot,
	}, {
		Create.Corner(Tokens.Radius.Key),
		Create.Padding(0, 9, 0, 9),
	})
	self.PillStroke = Create.Stroke("Outline", 0.92)
	self.PillStroke.Parent = pill
	self.KeyLabel = Create.Text({
		Text = self.Value,
		Size = UDim2.fromScale(0, 1),
		AutomaticSize = Enum.AutomaticSize.X,
		TextSize = Tokens.Text.Small,
		Theme = { TextColor3 = "TextSoft" },
		Parent = pill,
	})

	self:Give(self.Hit.Activated:Connect(function()
		if self.Locked or self.Config.CanChange == false then
			return
		end
		self:_listen(true)
	end))

	self:Give(UserInputService.InputBegan:Connect(function(input: InputObject, processed: boolean)
		local name = if input.UserInputType == Enum.UserInputType.Keyboard
			then input.KeyCode.Name
			else mouseNames[input.UserInputType]
		if not name then
			return
		end
		if self.Listening then
			-- первый клик мышью — тот самый, что открыл ожидание: пропускаем
			if name == "MouseButton1" and not self._armed then
				return
			end
			self:_listen(false)
			if name == "Escape" or name == "Backspace" then
				self:Set("None")
			else
				self:Set(name)
			end
			return
		end
		if processed or UserInputService:GetFocusedTextBox() then
			return
		end
		if name == self.Value and not self.Locked then
			self:Fire(name)
		end
	end))
end

function Keybind:_listen(on: boolean)
	self.Listening = on
	self._armed = false
	if on then
		task.defer(function()
			self._armed = true
		end)
	end
	self.KeyLabel.Text = if on then "Press a key…" else self.Value
	Theme.Rebind(self.KeyLabel, "TextColor3", if on then "Accent2" else "TextSoft")
	Theme.Rebind(self.PillStroke, "Color", if on then "Accent2" else "Outline")
	self.PillStroke.Transparency = if on then 0.5 else 0.92
end

function Keybind:Set(key: any, fireChanged: boolean?)
	self.Value = keyName(key)
	if self.KeyLabel and not self.Listening then
		self.KeyLabel.Text = self.Value
	end
	local changed = self.Config.ChangedCallback
	if changed and fireChanged ~= false then
		task.spawn(changed, self.Value)
	end
end

return Keybind

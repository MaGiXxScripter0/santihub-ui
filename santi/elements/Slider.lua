-- Слайдер: дорожка под названием, значение справа. Перетаскивание мышью/пальцем,
-- клик по числу — ввод значения с клавиатуры.
-- Config: Value = { Min, Max, Default }, Step, Suffix. API: Value (число), :Set(value).
local Class = require("../core/Class")
local Element = require("./Element")
local Create = require("../core/Create")
local Services = require("../core/Services")
local Tokens = require("../core/Tokens")

local UserInputService = Services.UserInputService

local Slider = Class.extend(Element, "Slider")
Slider.Kind = "Slider"

local function decimals(step: number): number
	local text = tostring(step)
	local dot = string.find(text, "%.")
	return if dot then #text - dot else 0
end

function Slider:init(container, config)
	local range = config.Value or {}
	self.Min = range.Min or config.Min or 0
	self.Max = range.Max or config.Max or 100
	self.Step = config.Step or 1
	self.Suffix = config.Suffix or ""
	self.Value = self:_snap(range.Default or config.Default or self.Min)
	Element.init(self, container, config)
end

function Slider:_snap(value: number): number
	local step = self.Step
	local snapped = math.floor((value - self.Min) / step + 0.5) * step + self.Min
	snapped = math.clamp(snapped, self.Min, self.Max)
	local places = decimals(step)
	local factor = 10 ^ places
	return math.floor(snapped * factor + 0.5) / factor
end

function Slider:_format(value: number): string
	local places = decimals(self.Step)
	local text = if places > 0 then string.format(`%.{places}f`, value) else tostring(math.floor(value + 0.5))
	return text .. self.Suffix
end

function Slider:Build()
	self:BuildRow({ Stacked = true })

	-- число справа от названия; это TextBox: клик — ввести своё значение
	local valueBox = Create.New("TextBox", {
		Name = "Value",
		BackgroundTransparency = 1,
		Text = self:_format(self.Value),
		ClearTextOnFocus = false,
		FontFace = Tokens.Font(),
		TextSize = Tokens.Text.Small,
		TextXAlignment = Enum.TextXAlignment.Right,
		Size = UDim2.fromOffset(60, 16),
		LayoutOrder = 3,
		Theme = { TextColor3 = "TextMuted" },
		Parent = self.Content:FindFirstChild("Line"),
	})
	self.ValueBox = valueBox

	local track = Create.New("Frame", {
		Name = "Track",
		Size = UDim2.new(1, 0, 0, Tokens.Size.Track),
		BackgroundTransparency = Tokens.Alpha.Track,
		Theme = { BackgroundColor3 = "Outline" },
		Parent = self.Slot,
	}, {
		Create.Corner(Tokens.Radius.Pill),
	})
	self.Fill = Create.New("Frame", {
		Name = "Fill",
		Size = UDim2.fromScale(0, 1),
		Theme = { BackgroundColor3 = "Accent2" },
		Parent = track,
	}, {
		Create.Corner(Tokens.Radius.Pill),
	})
	local thumb = Create.New("Frame", {
		Name = "Thumb",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0, 0.5),
		Size = UDim2.fromOffset(Tokens.Size.Thumb, Tokens.Size.Thumb),
		ZIndex = 3,
		Theme = { BackgroundColor3 = "Knob" },
		Parent = track,
	}, {
		Create.Corner(Tokens.Radius.Pill),
	})
	-- ореол вокруг ручки
	local halo = Create.Stroke("Accent2", 0.75, 3)
	halo.Parent = thumb
	self.Thumb = thumb
	self.Track = track

	-- зона захвата выше дорожки, чтобы попадать пальцем
	local hit = Create.Hitbox({
		Name = "Hit",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, -8, 0.5, 0),
		Size = UDim2.new(1, 16, 0, 22),
		Parent = track,
	})

	local activeInput: InputObject? = nil
	local function updateFrom(x: number)
		local alpha = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
		self:Set(self.Min + (self.Max - self.Min) * alpha)
	end

	self:Give(hit.InputBegan:Connect(function(input: InputObject)
		if self.Locked then
			return
		end
		local kind = input.UserInputType
		if kind == Enum.UserInputType.MouseButton1 or kind == Enum.UserInputType.Touch then
			activeInput = input
			updateFrom(input.Position.X)
		end
	end))
	self:Give(UserInputService.InputChanged:Connect(function(input: InputObject)
		if not activeInput then
			return
		end
		if input.UserInputType == Enum.UserInputType.MouseMovement or input == activeInput then
			updateFrom(input.Position.X)
		end
	end))
	self:Give(UserInputService.InputEnded:Connect(function(input: InputObject)
		if activeInput and (input == activeInput or input.UserInputType == activeInput.UserInputType) then
			activeInput = nil
		end
	end))

	self:Give(valueBox.FocusLost:Connect(function()
		local number = tonumber((string.gsub(valueBox.Text, "[^%d%.%-]", "")))
		if number and not self.Locked then
			self:Set(number)
		end
		valueBox.Text = self:_format(self.Value)
	end))

	self:_render(false)
end

function Slider:_render(animate: boolean)
	local alpha = if self.Max > self.Min then (self.Value - self.Min) / (self.Max - self.Min) else 0
	local info = if animate then TweenInfo.new(0.08, Enum.EasingStyle.Quad) else TweenInfo.new(0)
	Create.Tween(self.Fill, { Size = UDim2.fromScale(alpha, 1) }, info)
	Create.Tween(self.Thumb, { Position = UDim2.fromScale(alpha, 0.5) }, info)
	if not self.ValueBox:IsFocused() then
		self.ValueBox.Text = self:_format(self.Value)
	end
end

function Slider:Set(value: number, fireCallback: boolean?)
	local snapped = self:_snap(tonumber(value) or self.Min)
	local changed = snapped ~= self.Value
	self.Value = snapped
	if self.Root then
		self:_render(true)
	end
	if changed and fireCallback ~= false then
		self:Fire(snapped)
	end
end

function Slider:SetMin(min: number)
	self.Min = min
	self:Set(self.Value)
end

function Slider:SetMax(max: number)
	self.Max = max
	self:Set(self.Value)
end

return Slider

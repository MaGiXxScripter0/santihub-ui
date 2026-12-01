-- Переключатель (Type = "Toggle") или галочка (Type = "Checkbox").
-- API: Value, :Set(value, fireCallback = true).
local Class = require("../core/Class")
local Element = require("./Element")
local Create = require("../core/Create")
local Icons = require("../core/Icons")
local Theme = require("../core/Theme")
local Tokens = require("../core/Tokens")

local Toggle = Class.extend(Element, "Toggle")
Toggle.Kind = "Toggle"

function Toggle:init(container, config)
	self.Value = config.Value == true or config.Default == true
	self.Type = config.Type or "Toggle"
	Element.init(self, container, config)
end

function Toggle:Build()
	self:BuildRow({ Interactive = true, Icon = self.Config.Icon })

	if self.Type == "Checkbox" then
		local size = Tokens.Size.Checkbox
		self.Control = Create.New("Frame", {
			Name = "Checkbox",
			Size = UDim2.fromOffset(size, size),
			BackgroundTransparency = 1,
			Theme = { BackgroundColor3 = "Accent" },
			Parent = self.Slot,
		}, {
			Create.Corner(Tokens.Radius.Small),
		})
		self.Stroke = Create.Stroke("Outline", 0.78, 1.5)
		self.Stroke.Parent = self.Control
		self.Check = Icons.Image("check", 12, "Knob", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			ImageTransparency = 1,
			Parent = self.Control,
		})
	else
		local size = Tokens.Size.Toggle
		self.Control = Create.New("Frame", {
			Name = "Switch",
			Size = UDim2.fromOffset(size.X, size.Y),
			BackgroundTransparency = Tokens.Alpha.TrackOff,
			Theme = { BackgroundColor3 = "Outline" },
			Parent = self.Slot,
		}, {
			Create.Corner(Tokens.Radius.Pill),
		})
		self.Knob = Create.New("Frame", {
			Name = "Knob",
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 2, 0.5, 0),
			Size = UDim2.fromOffset(Tokens.Size.Knob, Tokens.Size.Knob),
			Theme = { BackgroundColor3 = "Knob" },
			Parent = self.Control,
		}, {
			Create.Corner(Tokens.Radius.Pill),
		})
	end

	self:Give(self.Hit.Activated:Connect(function()
		if not self.Locked then
			self:Set(not self.Value)
		end
	end))

	self:_render(false)
end

function Toggle:_render(animate: boolean)
	local info = if animate then Tokens.Motion.Switch else TweenInfo.new(0)
	local on = self.Value
	if self.Type == "Checkbox" then
		Create.Tween(self.Control, { BackgroundTransparency = if on then 0 else 1 }, info)
		Create.Tween(self.Stroke, { Transparency = if on then 1 else 0.78 }, info)
		Create.Tween(self.Check, { ImageTransparency = if on then 0 else 1 }, info)
		-- галочка «выпрыгивает» с лёгким отскоком
		if animate and on then
			local pop = self.Check:FindFirstChild("Pop") or Create.New("UIScale", { Name = "Pop", Parent = self.Check })
			pop.Scale = 0.5
			Create.Tween(pop, { Scale = 1 }, Tokens.Motion.Release)
		end
	else
		if on then
			Theme.Rebind(self.Control, "BackgroundColor3", "Accent", info)
		else
			Theme.Rebind(self.Control, "BackgroundColor3", "Outline", info)
		end
		Create.Tween(self.Control, { BackgroundTransparency = if on then 0 else Tokens.Alpha.TrackOff }, info)
		local x = if on then Tokens.Size.Toggle.X - Tokens.Size.Knob - 2 else 2
		Create.Tween(self.Knob, { Position = UDim2.new(0, x, 0.5, 0) }, if animate then Tokens.Motion.Slide else info)
		-- ручка на ходу чуть «вздувается» и возвращается с отскоком
		if animate then
			local pulse = self.Knob:FindFirstChild("Pulse") or Create.New("UIScale", { Name = "Pulse", Parent = self.Knob })
			local grow = Create.Tween(pulse, { Scale = 1.14 }, Tokens.Motion.Press)
			grow.Completed:Once(function()
				Create.Tween(pulse, { Scale = 1 }, Tokens.Motion.Release)
			end)
		end
	end
end

function Toggle:Set(value: boolean, fireCallback: boolean?)
	value = value == true
	local changed = value ~= self.Value
	self.Value = value
	if self.Root then
		self:_render(true)
	end
	if changed and fireCallback ~= false then
		self:Fire(value)
	end
end

return Toggle

-- Полоса прогресса. Config: Value (0..Max), Max (100), Indeterminate, Suffix ("%").
-- API: :Set(value), :SetIndeterminate(on).
local Class = require("../core/Class")
local Element = require("./Element")
local Create = require("../core/Create")
local Services = require("../core/Services")
local Tokens = require("../core/Tokens")

local ProgressBar = Class.extend(Element, "ProgressBar")
ProgressBar.Kind = "Progress"

function ProgressBar:init(container, config)
	self.Max = config.Max or 100
	self.Value = math.clamp(config.Value or 0, 0, self.Max)
	self.Indeterminate = config.Indeterminate == true
	Element.init(self, container, config)
end

function ProgressBar:Build()
	self:BuildRow({ Stacked = true })

	self.ValueLabel = Create.Text({
		Name = "Value",
		Size = UDim2.fromOffset(0, 16),
		AutomaticSize = Enum.AutomaticSize.X,
		TextSize = Tokens.Text.Small,
		LayoutOrder = 3,
		Theme = { TextColor3 = "TextMuted" },
		Parent = self.Content:FindFirstChild("Line"),
	})

	local track = Create.New("Frame", {
		Name = "Track",
		Size = UDim2.new(1, 0, 0, Tokens.Size.Progress),
		BackgroundTransparency = 0.92,
		ClipsDescendants = true,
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

	-- бегущий отрезок для неопределённого прогресса
	self:Give(Services.RunService.Heartbeat:Connect(function()
		if not self.Indeterminate then
			return
		end
		local t = (os.clock() % 1.4) / 1.4
		self.Fill.Size = UDim2.fromScale(0.28, 1)
		self.Fill.Position = UDim2.fromScale(-0.28 + t * 1.28, 0)
	end))

	self:_render(false)
end

function ProgressBar:_render(animate: boolean)
	if self.Indeterminate then
		self.ValueLabel.Text = self.Config.IndeterminateText or ""
		return
	end
	local alpha = if self.Max > 0 then self.Value / self.Max else 0
	self.Fill.Position = UDim2.fromScale(0, 0)
	Create.Tween(self.Fill, { Size = UDim2.fromScale(alpha, 1) }, if animate then Tokens.Motion.Switch else TweenInfo.new(0))
	self.ValueLabel.Text = string.format("%d", math.floor(alpha * 100 + 0.5)) .. (self.Config.Suffix or "%")
end

function ProgressBar:Set(value: number)
	self.Value = math.clamp(tonumber(value) or 0, 0, self.Max)
	self.Indeterminate = false
	if self.Root then
		self:_render(true)
	end
end

function ProgressBar:SetIndeterminate(on: boolean)
	self.Indeterminate = on
	if self.Root then
		self:_render(false)
	end
end

return ProgressBar

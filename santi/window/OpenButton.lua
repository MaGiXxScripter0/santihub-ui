-- Кнопка открытия окна, пока оно скрыто: тёмная пилюля сверху по центру, её можно перетащить.
-- По умолчанию видна только на сенсорных устройствах (на ПК окно открывается клавишей).
-- Config: Enabled, Title, Icon.
local Class = require("../core/Class")
local Component = require("../core/Component")
local Create = require("../core/Create")
local Draggable = require("../core/Draggable")
local Icons = require("../core/Icons")
local Services = require("../core/Services")
local Tokens = require("../core/Tokens")

local OpenButton = Class.extend(Component, "OpenButton")

function OpenButton:init(window: any, config: { [string]: any })
	Component.init(self)
	self.Window = window
	self.Enabled = if config.Enabled ~= nil then config.Enabled else Services.IsTouch()

	local button = Create.New("TextButton", {
		Name = "OpenButton",
		Text = "",
		AutoButtonColor = false,
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 16),
		Size = UDim2.fromOffset(0, 38),
		AutomaticSize = Enum.AutomaticSize.X,
		Visible = false,
		ZIndex = 20,
		Theme = { BackgroundColor3 = "Window" },
		Parent = window.Gui,
	}, {
		Create.Corner(Tokens.Radius.Pill),
		Create.Stroke("Outline", 0.88),
		Create.Padding(0, 14, 0, 8),
		Create.List(Enum.FillDirection.Horizontal, 8, { VerticalAlignment = Enum.VerticalAlignment.Center }),
	})
	self.Root = button
	local logo = Create.New("Frame", {
		Size = UDim2.fromOffset(26, 26),
		LayoutOrder = 1,
		Theme = { BackgroundColor3 = "Surface" },
		Parent = button,
	}, {
		Create.Corner(Tokens.Radius.Pill),
	})
	self.Logo = Icons.Image(config.Icon or window.Config.Icon or "shield", 15, "Accent", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Parent = logo,
	})
	self.Label = Create.Text({
		Text = config.Title or window.Title,
		Size = UDim2.fromScale(0, 1),
		AutomaticSize = Enum.AutomaticSize.X,
		FontFace = Tokens.Font(Tokens.Weight.Bold),
		LayoutOrder = 2,
		Parent = button,
	})
	Icons.Image("grip-vertical", 12, "TextDisabled", { LayoutOrder = 3, Parent = button })

	local drag = Draggable.new(button, button)
	self:Give(drag)
	self:Give(button.Activated:Connect(function()
		-- после перетаскивания отпускание пальца — не клик
		if not drag.Moved then
			window:Open()
		end
	end))
end

function OpenButton:Update()
	if self.Root then
		self.Root.Visible = self.Enabled and self.Window.Closed
	end
end

function OpenButton:Edit(config: { [string]: any })
	if config.Enabled ~= nil then
		self.Enabled = config.Enabled
	end
	if config.Title then
		self.Label.Text = config.Title
	end
	if config.Icon then
		self.Logo.Image = Icons.Get(config.Icon) or ""
	end
	self:Update()
end

return OpenButton

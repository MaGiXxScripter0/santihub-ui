-- Попап вне окна (например, приветствие при запуске): затемнение на весь экран,
-- карточка с баннером (синее свечение по центру сверху + логотип), текст и кнопки.
-- Config: Title, Content, Icon, Banner (true), Buttons = { { Title, Variant, Callback } }.
local Class = require("../core/Class")
local Component = require("../core/Component")
local Buttons = require("../core/Buttons")
local Create = require("../core/Create")
local Icons = require("../core/Icons")
local Services = require("../core/Services")
local Signal = require("../core/Signal")
local Tokens = require("../core/Tokens")

local Popup = Class.extend(Component, "Popup")

local WIDTH = 340

function Popup:init(config: { [string]: any })
	Component.init(self)
	self.Config = config
	self.Closed = Signal.new()

	local gui = Create.New("ScreenGui", {
		Name = tostring(math.random(1e8, 1e9)),
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 1001,
	})
	gui.Parent = Services.GuiParent()
	self:Give(gui)

	local dim = Create.New("TextButton", {
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 0.45,
		Theme = { BackgroundColor3 = "Overlay" },
		Parent = gui,
	})
	self.Root = dim

	local holder = Create.Frame({
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(WIDTH, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = dim,
	})
	local scale = Create.New("UIScale", { Scale = 0.96, Parent = holder })
	Create.Tween(scale, { Scale = 1 }, Tokens.Motion.Switch)
	Create.Shadow(30, 0.4, 0).Parent = holder

	-- CanvasGroup обрезает баннер по скруглённым углам карточки
	local card = Create.New("CanvasGroup", {
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Theme = { BackgroundColor3 = "Surface" },
		Parent = holder,
	}, {
		Create.Corner(Tokens.Radius.Dialog),
		Create.Stroke("Outline", 0.92),
		Create.List(Enum.FillDirection.Vertical, 0),
	})

	if config.Banner ~= false then
		Create.New("Frame", {
			Name = "Banner",
			Size = UDim2.new(1, 0, 0, 96),
			ClipsDescendants = true,
			LayoutOrder = 1,
			Theme = { BackgroundColor3 = "Window" },
			Parent = card,
		}, {
			Create.Glow({
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0),
				Size = UDim2.new(1, 40, 0, 220),
				ImageTransparency = 0.55,
			}),
			Icons.Image(config.Icon or "shield", 40, "Accent", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				ZIndex = 2,
			}),
		})
	end

	local body = Create.Frame({
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = 2,
		Parent = card,
	}, {
		Create.Padding(16, 18, 18, 18),
		Create.List(Enum.FillDirection.Vertical, 12),
	})
	local text = Create.Frame({
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = 1,
		Parent = body,
	}, {
		Create.List(Enum.FillDirection.Vertical, 4),
	})
	Create.Text({
		Text = config.Title or "",
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true,
		TextSize = Tokens.Text.Dialog,
		FontFace = Tokens.Font(Tokens.Weight.Bold),
		LayoutOrder = 1,
		Parent = text,
	})
	if config.Content then
		Create.Text({
			Text = config.Content,
			Size = UDim2.fromScale(1, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			TextWrapped = true,
			LineHeight = 1.15,
			LayoutOrder = 2,
			Theme = { TextColor3 = "TextMuted" },
			Parent = text,
		})
	end

	local buttons = config.Buttons or { { Title = "OK", Variant = "Primary" } }
	local row = Create.Frame({
		Size = UDim2.new(1, 0, 0, Tokens.Size.Button),
		LayoutOrder = 2,
		Parent = body,
	}, {
		Create.List(Enum.FillDirection.Horizontal, 8),
	})
	for index, spec in buttons do
		local button = Buttons.Pill({ Title = spec.Title, Variant = spec.Variant, Icon = spec.Icon }, {
			AutomaticSize = Enum.AutomaticSize.None,
			Size = UDim2.fromScale(0, 1),
			LayoutOrder = index,
			Parent = row,
		})
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill, Parent = button })
		self:Give(button.Activated:Connect(function()
			if spec.Callback then
				task.spawn(spec.Callback)
			end
			self:Close()
		end))
	end
end

function Popup:Close()
	if self.Destroyed then
		return
	end
	self.Closed:Fire()
	self:Destroy()
end

-- Ждать, пока попап закроют (для сценария «приветствие → окно»).
function Popup:Wait()
	if not self.Destroyed then
		self.Closed:Wait()
	end
end

return Popup

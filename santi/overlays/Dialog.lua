-- Диалог поверх окна: затемнение в границах окна, карточка по центру,
-- цветной кружок-иконка, заголовок, текст, кнопки-пилюли.
-- Config: Title, Content, Icon, Type ("Danger" | "Success" | "Warning" | "Info"),
--         Buttons = { { Title, Variant, Callback } }. API: :Close().
local Class = require("../core/Class")
local Component = require("../core/Component")
local Buttons = require("../core/Buttons")
local Create = require("../core/Create")
local Icons = require("../core/Icons")
local Tokens = require("../core/Tokens")

local Dialog = Class.extend(Component, "Dialog")

local typeTokens = {
	Danger = "Danger",
	Error = "Danger",
	Success = "Success",
	Warning = "Warning",
	Info = "Accent2",
}

-- Карточка диалога: используется и окном, и Popup/KeySystem вне окна.
function Dialog.Card(config: { [string]: any }, onButton: (any) -> ()): Frame
	local token = typeTokens[config.Type or ""] or "Accent"
	local card = Create.New("Frame", {
		Name = "Card",
		Size = UDim2.fromOffset(config.Width or 340, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Theme = { BackgroundColor3 = "Surface" },
	}, {
		Create.Corner(Tokens.Radius.Dialog),
		Create.Stroke("Outline", 0.92),
		Create.Padding(18),
		Create.List(Enum.FillDirection.Vertical, 14),
	})

	local top = Create.Frame({
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = 1,
		Parent = card,
	}, {
		Create.List(Enum.FillDirection.Horizontal, 12),
	})
	if config.Icon then
		Create.New("Frame", {
			Name = "Badge",
			Size = UDim2.fromOffset(34, 34),
			BackgroundTransparency = 0.88,
			LayoutOrder = 1,
			Theme = { BackgroundColor3 = token },
			Parent = top,
		}, {
			Create.Corner(Tokens.Radius.Pill),
			Icons.Image(config.Icon, 16, token, {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
			}),
		})
	end
	local text = Create.Frame({
		Size = UDim2.fromScale(0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = 2,
		Parent = top,
	}, {
		Create.List(Enum.FillDirection.Vertical, 4),
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
	})
	Create.Text({
		Text = config.Title or "",
		Size = UDim2.new(1, 0, 0, 0),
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
			Size = UDim2.new(1, 0, 0, 0),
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
		Name = "Buttons",
		Size = UDim2.new(1, 0, 0, Tokens.Size.Button),
		LayoutOrder = 3,
		Parent = card,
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
		button.Activated:Connect(function()
			onButton(spec)
		end)
	end
	return card
end

function Dialog:init(window: any, config: { [string]: any })
	Component.init(self)
	self.Window = window
	self.Config = config

	local layer = window.DialogLayer
	local dim = Create.New("TextButton", {
		Name = "Dialog",
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Theme = { BackgroundColor3 = "Overlay" },
		Parent = layer,
	}, {
		Create.Corner(window.LayoutClass.Radius),
	})
	self.Root = dim
	Create.Tween(dim, { BackgroundTransparency = Tokens.Alpha.Overlay }, Tokens.Motion.Hover)

	local card = Dialog.Card(config, function(spec)
		self:Close()
		if spec.Callback then
			task.spawn(spec.Callback)
		end
	end)
	-- тень рядом с карточкой, а не внутри (там UIListLayout)
	local holder = Create.Frame({
		Name = "Holder",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(card.Size.X.Offset, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = dim,
	})
	Create.Shadow(30, 0.45, 0).Parent = holder
	card.Parent = holder
	local scale = Create.New("UIScale", { Scale = 0.96, Parent = holder })
	Create.Tween(scale, { Scale = 1 }, Tokens.Motion.Switch)

	self:Give(window.Destroying:Connect(function()
		self:Destroy()
	end))
end

function Dialog:Close()
	self:Destroy()
end

return Dialog

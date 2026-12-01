-- Кнопки-пилюли для диалогов, абзацев и экрана ключа.
-- Варианты: Primary (белый градиент), Secondary (прозрачная с обводкой), Accent (синяя), Danger.
local Create = require("./Create")
local Icons = require("./Icons")
local Theme = require("./Theme")
local Tokens = require("./Tokens")

local Buttons = {}

export type ButtonConfig = {
	Title: string,
	Variant: string?,
	Icon: any?,
	Callback: (() -> ())?,
	Height: number?,
	TextSize: number?,
}

local styles = {
	Primary = { bg = "Primary", text = "PrimaryText", alpha = 0, weight = Tokens.Weight.SemiBold, gradient = true },
	Secondary = { bg = "Outline", text = "Text", alpha = Tokens.Alpha.Field, weight = Tokens.Weight.Medium, stroke = true },
	Accent = { bg = "Accent", text = "Knob", alpha = 0, weight = Tokens.Weight.SemiBold },
	Danger = { bg = "Danger", text = "DangerText", alpha = 0, weight = Tokens.Weight.SemiBold },
	DangerSoft = { bg = "Danger", text = "Danger", alpha = 0.88, weight = Tokens.Weight.Medium },
}

-- Возвращает TextButton. Ширину задаёт родитель (Size), по умолчанию — по тексту.
function Buttons.Pill(config: ButtonConfig, props: { [string]: any }?): TextButton
	local style = styles[config.Variant or "Secondary"] or styles.Secondary
	local height = config.Height or Tokens.Size.Button

	local base: { [string]: any } = {
		Name = config.Title,
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.new(0, 0, 0, height),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = style.alpha,
		Theme = { BackgroundColor3 = style.bg },
	}
	for key, value in props or {} do
		base[key] = value
	end

	local button = Create.New("TextButton", base, {
		Create.Corner(Tokens.Radius.Pill),
		Create.Padding(0, 16, 0, 16),
		Create.List(Enum.FillDirection.Horizontal, 7, {
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center,
		}),
	})

	if style.gradient then
		Create.New("UIGradient", {
			Rotation = 90,
			Theme = {
				Color = function(color)
					return ColorSequence.new(color("Primary"), color("PrimaryEnd"))
				end,
			},
			Parent = button,
		})
	end
	if style.stroke then
		Create.Stroke("Outline", Tokens.Alpha.Outline).Parent = button
	end
	if config.Icon then
		Icons.Image(config.Icon, 14, style.text, { LayoutOrder = 1, Parent = button })
	end
	Create.Text({
		Name = "Label",
		Text = config.Title,
		AutomaticSize = Enum.AutomaticSize.XY,
		TextSize = config.TextSize or Tokens.Text.Body,
		FontFace = Tokens.Font(style.weight),
		LayoutOrder = 2,
		Theme = { TextColor3 = style.text },
		Parent = button,
	})

	-- лёгкое затемнение при наведении
	local baseAlpha = style.alpha
	button.MouseEnter:Connect(function()
		Create.Tween(button, { BackgroundTransparency = math.min(baseAlpha + 0.08, 0.99) }, Tokens.Motion.Hover)
	end)
	button.MouseLeave:Connect(function()
		Create.Tween(button, { BackgroundTransparency = baseAlpha }, Tokens.Motion.Hover)
	end)
	-- нажатие: заметнее темнеет и мягко возвращается
	button.MouseButton1Down:Connect(function()
		Create.Tween(button, { BackgroundTransparency = math.min(baseAlpha + 0.2, 0.99) }, Tokens.Motion.Press)
	end)
	button.MouseButton1Up:Connect(function()
		Create.Tween(button, { BackgroundTransparency = math.min(baseAlpha + 0.08, 0.99) }, Tokens.Motion.Switch)
	end)
	if config.Callback then
		button.Activated:Connect(function()
			task.spawn(config.Callback :: () -> ())
		end)
	end
	return button
end

-- Круглая кнопка-иконка (шапка окна, закрытие диалога).
function Buttons.Icon(icon: any, size: number?, props: { [string]: any }?): TextButton
	local s = size or Tokens.Size.IconButton
	local base: { [string]: any } = {
		Name = tostring(icon),
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.fromOffset(s, s),
		BackgroundTransparency = Tokens.Alpha.Field,
		Theme = { BackgroundColor3 = "Outline" },
	}
	for key, value in props or {} do
		base[key] = value
	end
	local button = Create.New("TextButton", base, {
		Create.Corner(Tokens.Radius.Pill),
		Create.Stroke("Outline", 0.92),
	})
	local image = Icons.Image(icon, math.floor(s * 0.47), "Icon", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Parent = button,
	})
	button.MouseEnter:Connect(function()
		Theme.Rebind(image, "ImageColor3", "Text", Tokens.Motion.Hover)
		Create.Tween(button, { BackgroundTransparency = 0.93 }, Tokens.Motion.Hover)
	end)
	button.MouseLeave:Connect(function()
		Theme.Rebind(image, "ImageColor3", "Icon", Tokens.Motion.Hover)
		Create.Tween(button, { BackgroundTransparency = base.BackgroundTransparency }, Tokens.Motion.Hover)
	end)
	-- сжимается иконка, а не кнопка: размер кнопки в раскладке шапки не прыгает
	Create.Press(button, 0.18, image)
	return button
end

return Buttons

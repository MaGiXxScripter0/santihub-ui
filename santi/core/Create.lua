-- Фабрика инстансов: свойства, привязка к теме, дети — одной записью.
--
--   Create.New("Frame", {
--   	Size = UDim2.fromOffset(100, 40),
--   	Theme = { BackgroundColor3 = "Card" },
--   }, { Create.Corner(16), Create.Stroke("Outline", Tokens.Alpha.CardOutline) })
local Theme = require("./Theme")
local Tokens = require("./Tokens")
local Services = require("./Services")

local Create = {}

type Props = { [string]: any }

function Create.New(className: string, props: Props?, children: { Instance }?): any
	local instance = Instance.new(className)
	local parent = nil
	if props then
		for key, value in props do
			if key == "Theme" then
				continue
			elseif key == "Parent" then
				parent = value
			else
				(instance :: any)[key] = value
			end
		end
		if props.Theme then
			Theme.Bind(instance, props.Theme)
		end
	end
	if children then
		for _, child in children do
			child.Parent = instance
		end
	end
	if parent then
		instance.Parent = parent
	end
	return instance
end

-- Прозрачный контейнер без фона.
function Create.Frame(props: Props?, children: { Instance }?): Frame
	local base: Props = { BackgroundTransparency = 1, BorderSizePixel = 0 }
	for key, value in props or {} do
		base[key] = value
	end
	return Create.New("Frame", base, children)
end

-- Текст со шрифтом и цветом по умолчанию.
function Create.Text(props: Props?, children: { Instance }?): TextLabel
	local base: Props = {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		FontFace = Tokens.Font(),
		TextSize = Tokens.Text.Body,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextTruncate = Enum.TextTruncate.None,
		AutoLocalize = false,
		Theme = { TextColor3 = "Text" },
	}
	for key, value in props or {} do
		base[key] = value
	end
	return Create.New("TextLabel", base, children)
end

-- Невидимая кнопка-зона нажатия поверх содержимого.
function Create.Hitbox(props: Props?): TextButton
	local base: Props = {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 5,
	}
	for key, value in props or {} do
		base[key] = value
	end
	return Create.New("TextButton", base)
end

function Create.Corner(radius: number): UICorner
	return Create.New("UICorner", { CornerRadius = UDim.new(0, radius) })
end

function Create.Stroke(token: string?, transparency: number?, thickness: number?): UIStroke
	return Create.New("UIStroke", {
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Thickness = thickness or 1,
		Transparency = transparency or Tokens.Alpha.Outline,
		Theme = { Color = token or "Outline" },
	})
end

function Create.Padding(top: number, right: number?, bottom: number?, left: number?): UIPadding
	local r = right or top
	return Create.New("UIPadding", {
		PaddingTop = UDim.new(0, top),
		PaddingRight = UDim.new(0, r),
		PaddingBottom = UDim.new(0, bottom or top),
		PaddingLeft = UDim.new(0, left or r),
	})
end

function Create.List(direction: Enum.FillDirection?, gap: number?, props: Props?): UIListLayout
	local base: Props = {
		FillDirection = direction or Enum.FillDirection.Vertical,
		Padding = UDim.new(0, gap or 0),
		SortOrder = Enum.SortOrder.LayoutOrder,
		VerticalAlignment = Enum.VerticalAlignment.Top,
	}
	for key, value in props or {} do
		base[key] = value
	end
	return Create.New("UIListLayout", base)
end

-- Вертикальный градиент прозрачности/цвета.
function Create.Gradient(props: Props?): UIGradient
	return Create.New("UIGradient", props)
end

-- Мягкая тень окна/диалога (9-slice).
function Create.Shadow(spread: number, transparency: number?, zIndex: number?): ImageLabel
	return Create.New("ImageLabel", {
		Name = "Shadow",
		BackgroundTransparency = 1,
		Image = Tokens.ShadowImage,
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Tokens.ShadowSlice,
		ImageTransparency = transparency or 0.55,
		Size = UDim2.new(1, spread * 2, 1, spread * 2),
		Position = UDim2.fromOffset(-spread, -spread),
		ZIndex = zIndex or 0,
		Theme = { ImageColor3 = "Shadow" },
	})
end

-- Свечение: та же размытая картинка, подкрашенная акцентом.
-- size/position — в координатах родителя; родитель должен обрезать (ClipsDescendants).
function Create.Glow(props: Props?): ImageLabel
	local base: Props = {
		Name = "Glow",
		BackgroundTransparency = 1,
		Image = Tokens.ShadowImage,
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Tokens.ShadowSlice,
		ImageTransparency = Tokens.Alpha.Glow,
		ZIndex = 0,
		Theme = { ImageColor3 = "Accent" },
	}
	for key, value in props or {} do
		base[key] = value
	end
	return Create.New("ImageLabel", base)
end

function Create.Tween(instance: Instance, goal: Props, info: TweenInfo?): Tween
	local tween = Services.TweenService:Create(instance, info or Tokens.Motion.Switch, goal)
	tween:Play()
	return tween
end

-- Ширина текста в пикселях (для пилюль и полей).
function Create.TextWidth(text: string, size: number, weight: Enum.FontWeight?): number
	local params = Instance.new("GetTextBoundsParams")
	params.Text = text
	params.Size = size
	params.Font = Tokens.Font(weight)
	params.Width = math.huge
	local ok, bounds = pcall(function()
		return Services.TextService:GetTextBoundsAsync(params)
	end)
	if ok then
		return math.ceil(bounds.X)
	end
	return #text * size * 0.55
end

return Create

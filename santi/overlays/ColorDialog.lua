-- Диалог выбора цвета: поле насыщенность/яркость, полоса оттенка, полоса прозрачности,
-- поля HEX и RGB, кнопки Cancel / Apply. Открывается поверх окна в слое оверлеев.
local Class = require("../core/Class")
local Component = require("../core/Component")
local Buttons = require("../core/Buttons")
local Create = require("../core/Create")
local Services = require("../core/Services")
local Tokens = require("../core/Tokens")

local UserInputService = Services.UserInputService

local ColorDialog = Class.extend(Component, "ColorDialog")

export type Options = {
	Title: string,
	Color: Color3,
	Transparency: number?, -- nil — без полосы прозрачности
	OnApply: (Color3, number?) -> (),
}

local WIDTH = 360

-- Перетаскивание по кадру: fn(x 0..1, y 0..1).
local function bindDrag(self: any, frame: GuiObject, fn: (number, number) -> ())
	local active: InputObject? = nil
	local function update(position: Vector3)
		-- InputObject.Position — без верхней панели, а окно в ScreenGui с IgnoreGuiInset
		local inset = Services.GuiService:GetGuiInset()
		local x = (position.X - frame.AbsolutePosition.X) / math.max(frame.AbsoluteSize.X, 1)
		local y = (position.Y + inset.Y - frame.AbsolutePosition.Y) / math.max(frame.AbsoluteSize.Y, 1)
		fn(math.clamp(x, 0, 1), math.clamp(y, 0, 1))
	end
	self:Give(frame.InputBegan:Connect(function(input: InputObject)
		local kind = input.UserInputType
		if kind == Enum.UserInputType.MouseButton1 or kind == Enum.UserInputType.Touch then
			active = input
			update(input.Position)
		end
	end))
	self:Give(UserInputService.InputChanged:Connect(function(input: InputObject)
		if active and (input.UserInputType == Enum.UserInputType.MouseMovement or input == active) then
			update(input.Position)
		end
	end))
	self:Give(UserInputService.InputEnded:Connect(function(input: InputObject)
		if active and (input == active or input.UserInputType == active.UserInputType) then
			active = nil
		end
	end))
end

local function field(text: string, order: number, parent: Instance): TextBox
	local box = Create.New("TextBox", {
		Text = text,
		ClearTextOnFocus = false,
		BackgroundTransparency = Tokens.Alpha.Field,
		FontFace = Tokens.Font(),
		TextSize = Tokens.Text.Small,
		Size = UDim2.new(0, 0, 0, Tokens.Size.Field),
		LayoutOrder = order,
		ZIndex = 62,
		Theme = { BackgroundColor3 = "Field", TextColor3 = "Text" },
		Parent = parent,
	}, {
		Create.Corner(Tokens.Radius.Field),
		Create.Stroke("Outline", Tokens.Alpha.Outline),
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Grow, GrowRatio = if order == 1 then 2 else 1 }),
	})
	return box
end

local function knob(size: number, parent: Instance): Frame
	return Create.New("Frame", {
		Name = "Knob",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(size, size),
		ZIndex = 64,
		Parent = parent,
	}, {
		Create.Corner(Tokens.Radius.Pill),
		Create.New("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 2 }),
	})
end

function ColorDialog:init(window: any, options: Options)
	Component.init(self)
	self.Window = window
	self.Options = options
	local h, s, v = options.Color:ToHSV()
	self.H, self.S, self.V = h, s, v
	self.Alpha = options.Transparency

	local layer = window.Overlay
	local dim = Create.New("TextButton", {
		Name = "ColorDim",
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 0.45,
		ZIndex = 59,
		Theme = { BackgroundColor3 = "Overlay" },
		Parent = layer,
	})
	self:Give(dim)
	self:Give(dim.Activated:Connect(function()
		self:Destroy()
	end))

	local holder = Create.Frame({
		Name = "ColorDialog",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(WIDTH, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		ZIndex = 60,
		Parent = layer,
	})
	self.Root = holder
	Create.Shadow(30, 0.4, 60).Parent = holder

	local panel = Create.New("Frame", {
		Name = "Panel",
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		ZIndex = 61,
		Theme = { BackgroundColor3 = "Surface" },
		Parent = holder,
	}, {
		Create.Corner(Tokens.Radius.Dialog),
		Create.Stroke("Outline", 0.92),
		Create.Padding(16),
		Create.List(Enum.FillDirection.Vertical, 14),
	})

	-- заголовок и образец цвета
	local top = Create.Frame({ Size = UDim2.new(1, 0, 0, 24), LayoutOrder = 1, ZIndex = 61, Parent = panel }, {
		Create.List(Enum.FillDirection.Horizontal, 10, { VerticalAlignment = Enum.VerticalAlignment.Center }),
	})
	Create.Text({
		Text = options.Title,
		Size = UDim2.fromScale(0, 1),
		TextSize = Tokens.Text.Brand,
		FontFace = Tokens.Font(Tokens.Weight.Bold),
		ZIndex = 62,
		LayoutOrder = 1,
		Parent = top,
	}, {
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
	})
	self.Swatch = Create.New("Frame", {
		Size = UDim2.fromOffset(44, 24),
		LayoutOrder = 2,
		ZIndex = 62,
		Parent = top,
	}, {
		Create.Corner(Tokens.Radius.Key),
		Create.Stroke("Outline", 0.85),
	})

	-- поле S/V
	local sv = Create.New("Frame", {
		Name = "SV",
		Size = UDim2.new(1, 0, 0, 180),
		LayoutOrder = 2,
		ZIndex = 62,
		Parent = panel,
	}, {
		Create.Corner(12),
	})
	Create.New("Frame", {
		Name = "White",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		ZIndex = 63,
		Parent = sv,
	}, {
		Create.Corner(12),
		Create.Gradient({ Transparency = NumberSequence.new(0, 1) }),
	})
	Create.New("Frame", {
		Name = "Black",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(0, 0, 0),
		ZIndex = 63,
		Parent = sv,
	}, {
		Create.Corner(12),
		Create.Gradient({ Rotation = 90, Transparency = NumberSequence.new(1, 0) }),
	})
	self.SV = sv
	self.SVKnob = knob(14, sv)

	-- оттенок
	local hue = Create.New("Frame", {
		Name = "Hue",
		Size = UDim2.new(1, 0, 0, 12),
		BackgroundColor3 = Color3.new(1, 1, 1),
		LayoutOrder = 3,
		ZIndex = 62,
		Parent = panel,
	}, {
		Create.Corner(Tokens.Radius.Pill),
		Create.Gradient({
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 1, 1)),
				ColorSequenceKeypoint.new(1 / 6, Color3.fromHSV(1 / 6, 1, 1)),
				ColorSequenceKeypoint.new(2 / 6, Color3.fromHSV(2 / 6, 1, 1)),
				ColorSequenceKeypoint.new(3 / 6, Color3.fromHSV(3 / 6, 1, 1)),
				ColorSequenceKeypoint.new(4 / 6, Color3.fromHSV(4 / 6, 1, 1)),
				ColorSequenceKeypoint.new(5 / 6, Color3.fromHSV(5 / 6, 1, 1)),
				ColorSequenceKeypoint.new(1, Color3.fromHSV(1, 1, 1)),
			}),
		}),
	})
	self.HueKnob = knob(18, hue)
	self.HueKnob.Position = UDim2.fromScale(0, 0.5)

	-- прозрачность
	if self.Alpha ~= nil then
		local alpha = Create.New("Frame", {
			Name = "Alpha",
			Size = UDim2.new(1, 0, 0, 12),
			LayoutOrder = 4,
			ZIndex = 62,
			Theme = { BackgroundColor3 = "SurfaceHigh" },
			Parent = panel,
		}, {
			Create.Corner(Tokens.Radius.Pill),
		})
		self.AlphaFill = Create.New("Frame", {
			Size = UDim2.fromScale(1, 1),
			ZIndex = 63,
			Parent = alpha,
		}, {
			Create.Corner(Tokens.Radius.Pill),
			Create.Gradient({ Transparency = NumberSequence.new(1, 0) }),
		})
		self.AlphaKnob = knob(18, alpha)
		bindDrag(self, alpha, function(x)
			self.Alpha = 1 - x
			self:_render(true)
		end)
	end

	-- HEX и RGB
	local inputs = Create.Frame({ Size = UDim2.new(1, 0, 0, Tokens.Size.Field), LayoutOrder = 5, ZIndex = 61, Parent = panel }, {
		Create.List(Enum.FillDirection.Horizontal, 6),
	})
	self.HexBox = field("", 1, inputs)
	self.RBox = field("", 2, inputs)
	self.GBox = field("", 3, inputs)
	self.BBox = field("", 4, inputs)

	self:Give(self.HexBox.FocusLost:Connect(function()
		local ok, color = pcall(Color3.fromHex, (string.gsub(self.HexBox.Text, "#", "")))
		if ok then
			self.H, self.S, self.V = color:ToHSV()
		end
		self:_render(true)
	end))
	for _, box in { self.RBox, self.GBox, self.BBox } do
		self:Give(box.FocusLost:Connect(function()
			local r = math.clamp(tonumber(self.RBox.Text) or 0, 0, 255)
			local g = math.clamp(tonumber(self.GBox.Text) or 0, 0, 255)
			local b = math.clamp(tonumber(self.BBox.Text) or 0, 0, 255)
			self.H, self.S, self.V = Color3.fromRGB(r, g, b):ToHSV()
			self:_render(true)
		end))
	end

	-- кнопки
	local actions = Create.Frame({ Size = UDim2.new(1, 0, 0, Tokens.Size.Button), LayoutOrder = 6, ZIndex = 61, Parent = panel }, {
		Create.List(Enum.FillDirection.Horizontal, 8),
	})
	for index, spec in { { Title = "Cancel", Variant = "Secondary" }, { Title = "Apply", Variant = "Primary" } } do
		local button = Buttons.Pill(spec, {
			AutomaticSize = Enum.AutomaticSize.None,
			Size = UDim2.fromScale(0, 1),
			LayoutOrder = index,
			ZIndex = 62,
			Parent = actions,
		})
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill, Parent = button })
		self:Give(button.Activated:Connect(function()
			if spec.Title == "Apply" then
				options.OnApply(self:GetColor(), self.Alpha)
			end
			self:Destroy()
		end))
	end
	-- ZIndex детей кнопок поднимаем вместе с панелью
	for _, child in actions:GetDescendants() do
		if child:IsA("GuiObject") then
			child.ZIndex = 62
		end
	end

	bindDrag(self, sv, function(x, y)
		self.S, self.V = x, 1 - y
		self:_render(true)
	end)
	bindDrag(self, hue, function(x)
		self.H = math.min(x, 0.999)
		self:_render(true)
	end)

	self:Give(window.Destroying:Connect(function()
		self:Destroy()
	end))
	self:_render(false)
end

function ColorDialog:GetColor(): Color3
	return Color3.fromHSV(self.H, self.S, self.V)
end

function ColorDialog:_render(_fromInput: boolean)
	local color = self:GetColor()
	self.SV.BackgroundColor3 = Color3.fromHSV(self.H, 1, 1)
	self.SVKnob.Position = UDim2.fromScale(self.S, 1 - self.V)
	self.SVKnob.BackgroundColor3 = color
	self.HueKnob.Position = UDim2.fromScale(self.H, 0.5)
	self.HueKnob.BackgroundColor3 = Color3.fromHSV(self.H, 1, 1)
	self.Swatch.BackgroundColor3 = color
	self.Swatch.BackgroundTransparency = self.Alpha or 0
	if self.AlphaFill then
		self.AlphaFill.BackgroundColor3 = color
		self.AlphaKnob.Position = UDim2.fromScale(1 - (self.Alpha or 0), 0.5)
		self.AlphaKnob.BackgroundColor3 = color
	end
	if not self.HexBox:IsFocused() then
		self.HexBox.Text = "#" .. string.upper(color:ToHex())
	end
	self.RBox.Text = tostring(math.floor(color.R * 255 + 0.5))
	self.GBox.Text = tostring(math.floor(color.G * 255 + 0.5))
	self.BBox.Text = tostring(math.floor(color.B * 255 + 0.5))
end

return ColorDialog

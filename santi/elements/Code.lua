-- Блок кода: шапка с именем файла и кнопкой Copy, моноширинный текст.
-- Config: Title (имя файла), Code, OnCopy. API: :SetCode(text).
local Class = require("../core/Class")
local Element = require("./Element")
local Buttons = require("../core/Buttons")
local Create = require("../core/Create")
local Tokens = require("../core/Tokens")

local Code = Class.extend(Element, "Code")
Code.Kind = "Code"
Code.NoDivider = true

function Code:Build()
	local root = Create.Frame({
		Name = "Code",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
	}, {
		Create.Padding(10, 0, 10, 0),
	})
	self.Root = root

	local box = Create.New("Frame", {
		Name = "Box",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Theme = { BackgroundColor3 = "Overlay" },
		BackgroundTransparency = 0.6,
		Parent = root,
	}, {
		Create.Corner(14),
		Create.Stroke("Outline", 0.92),
		Create.List(Enum.FillDirection.Vertical, 0),
	})

	-- шапка: линия снизу лежит вне раскладки, ряд с подписью и кнопкой — отдельным кадром
	local headerBox = Create.Frame({
		Name = "Header",
		Size = UDim2.new(1, 0, 0, 36),
		LayoutOrder = 1,
		Parent = box,
	}, {
		Create.New("Frame", {
			Name = "Line",
			BorderSizePixel = 0,
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.fromScale(0, 1),
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundTransparency = Tokens.Alpha.Divider,
			Theme = { BackgroundColor3 = "Outline" },
		}),
	})
	local header = Create.Frame({
		Name = "Row",
		Size = UDim2.fromScale(1, 1),
		Parent = headerBox,
	}, {
		Create.Padding(0, 8, 0, 14),
		Create.List(Enum.FillDirection.Horizontal, 8, { VerticalAlignment = Enum.VerticalAlignment.Center }),
	})
	self.TitleLabel = Create.Text({
		Text = self.Title,
		Size = UDim2.fromScale(0, 1),
		TextSize = Tokens.Text.Small,
		LayoutOrder = 1,
		Theme = { TextColor3 = "TextMuted" },
		Parent = header,
	}, {
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
	})
	local copy = Buttons.Pill({ Title = "Copy", Height = 26, TextSize = Tokens.Text.Small }, {
		LayoutOrder = 2,
		Parent = header,
	})
	copy:FindFirstChildOfClass("UIPadding").PaddingLeft = UDim.new(0, 10)
	copy:FindFirstChildOfClass("UIPadding").PaddingRight = UDim.new(0, 10)

	self.CodeLabel = Create.Text({
		Name = "Source",
		Text = self.Config.Code or "",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top,
		FontFace = Font.fromEnum(Enum.Font.Code),
		TextSize = Tokens.Text.Small,
		LineHeight = 1.25,
		LayoutOrder = 2,
		Theme = { TextColor3 = "TextSoft" },
		Parent = box,
	}, {
		Create.Padding(12, 14, 12, 14),
	})

	self:Give(copy.Activated:Connect(function()
		local ok = pcall(function()
			(setclipboard :: any)(self.CodeLabel.Text)
		end)
		local label = copy:FindFirstChild("Label") :: TextLabel?
		if label then
			label.Text = if ok then "Copied" else "No clipboard"
			task.delay(1.2, function()
				if label.Parent then
					label.Text = "Copy"
				end
			end)
		end
		if self.Config.OnCopy then
			task.spawn(self.Config.OnCopy)
		end
	end))
end

function Code:SetCode(text: string)
	if self.CodeLabel then
		self.CodeLabel.Text = text
	end
end

function Code:SearchText(): string
	return string.lower(self.Title)
end

return Code

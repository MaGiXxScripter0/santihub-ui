-- Разделитель внутри карточки: тонкая линия или подпись группы (Title).
local Class = require("../core/Class")
local Element = require("./Element")
local Create = require("../core/Create")
local Tokens = require("../core/Tokens")

local Divider = Class.extend(Element, "Divider")
Divider.Kind = "Divider"

function Divider:Build()
	local root = Create.Frame({
		Name = "Divider",
		Size = UDim2.new(1, 0, 0, if self.Title ~= "" then 30 else 13),
	})
	self.Root = root
	if self.Title ~= "" then
		self.TitleLabel = Create.Text({
			Text = self.Title,
			Size = UDim2.new(1, 0, 0, 16),
			Position = UDim2.fromOffset(0, 12),
			TextSize = Tokens.Text.Caption,
			Theme = { TextColor3 = "TextMuted" },
			Parent = root,
		})
	else
		Create.New("Frame", {
			BorderSizePixel = 0,
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.fromScale(0, 0.5),
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundTransparency = 0.92,
			Theme = { BackgroundColor3 = "Outline" },
			Parent = root,
		})
	end
end

-- у разделителя своя линия, общий разделитель строк ему не нужен
Divider.NoDivider = true

function Divider:SearchText(): string
	return ""
end

return Divider

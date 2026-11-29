-- Текстовый блок: теги сверху, заголовок, описание, ряд кнопок снизу.
-- Config: Title, Desc, Tags = { "New", { Title = "Premium", Color = "Accent2" } },
--         Buttons = { { Title, Variant, Icon, Callback } }.
local Class = require("../core/Class")
local Element = require("./Element")
local Buttons = require("../core/Buttons")
local Create = require("../core/Create")
local Tokens = require("../core/Tokens")

local Paragraph = Class.extend(Element, "Paragraph")
Paragraph.Kind = "Paragraph"

-- цвет тега → (фон, текст, прозрачность фона)
local tagStyles = {
	Accent = { "Accent", "AccentText", 0.84 },
	Accent2 = { "Accent2", "Accent2", 0.88 },
	Warning = { "Warning", "Warning", 0.86 },
	Success = { "Success", "Success", 0.86 },
	Danger = { "Danger", "Danger", 0.86 },
	Neutral = { "Outline", "TextSoft", 0.94 },
}

local function makeTag(tag: any, order: number): Frame
	local title = if typeof(tag) == "table" then tag.Title else tostring(tag)
	local style = tagStyles[if typeof(tag) == "table" then tag.Color or "Neutral" else "Neutral"] or tagStyles.Neutral
	return Create.New("Frame", {
		Name = title,
		Size = UDim2.fromOffset(0, 20),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = style[3],
		LayoutOrder = order,
		Theme = { BackgroundColor3 = style[1] },
	}, {
		Create.Corner(Tokens.Radius.Pill),
		Create.Padding(0, 8, 0, 8),
		Create.Text({
			Text = title,
			Size = UDim2.fromScale(0, 1),
			AutomaticSize = Enum.AutomaticSize.X,
			TextSize = Tokens.Text.Caption,
			FontFace = Tokens.Font(Tokens.Weight.Medium),
			Theme = { TextColor3 = style[2] },
		}),
	})
end

function Paragraph:Build()
	self:BuildRow({ Stacked = true })
	local config = self.Config

	if config.Tags and #config.Tags > 0 then
		local tags = Create.Frame({
			Name = "Tags",
			Size = UDim2.new(1, 0, 0, 20),
			LayoutOrder = 0,
			Parent = self.Content,
		}, {
			Create.List(Enum.FillDirection.Horizontal, 6),
		})
		for index, tag in config.Tags do
			makeTag(tag, index).Parent = tags
		end
	end

	-- в абзаце описание читается как текст: чуть больше межстрочный интервал
	self.DescLabel.LineHeight = 1.15

	if config.Buttons and #config.Buttons > 0 then
		local row = Create.Frame({
			Name = "Buttons",
			Size = UDim2.new(1, 0, 0, Tokens.Size.Button),
			Parent = self.Slot,
		}, {
			Create.List(Enum.FillDirection.Horizontal, 8),
		})
		for index, button in config.Buttons do
			local pill = Buttons.Pill(button, {
				AutomaticSize = Enum.AutomaticSize.None,
				Size = UDim2.new(0, 0, 1, 0),
				LayoutOrder = index,
				Parent = row,
			})
			Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill, Parent = pill })
		end
	else
		self.Slot.Visible = false
	end
end

return Paragraph

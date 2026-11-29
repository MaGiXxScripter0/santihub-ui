-- Выбор цвета: образец справа, описание — HEX и прозрачность; клик открывает ColorDialog.
-- Config: Default (Color3), Transparency (число или nil — без прозрачности).
-- Колбэк: (color, transparency). API: Color, Transparency, :Update(color, transparency).
local Class = require("../core/Class")
local Element = require("./Element")
local ColorDialog = require("../overlays/ColorDialog")
local Create = require("../core/Create")
local Tokens = require("../core/Tokens")

local Colorpicker = Class.extend(Element, "Colorpicker")
Colorpicker.Kind = "Color"

function Colorpicker:init(container, config)
	self.Color = config.Default or config.Value or Color3.fromRGB(51, 96, 255)
	self.Transparency = config.Transparency
	Element.init(self, container, config)
end

function Colorpicker:_describe(): string
	local text = "#" .. string.upper(self.Color:ToHex())
	if self.Transparency ~= nil then
		text ..= ` · {math.floor(self.Transparency * 100 + 0.5)}% transparent`
	end
	return text
end

function Colorpicker:Build()
	if self.Desc == nil then
		self.Desc = self:_describe()
		self._autoDesc = true
	end
	self:BuildRow({ Interactive = true })

	self.Swatch = Create.New("Frame", {
		Name = "Swatch",
		Size = UDim2.fromOffset(44, 26),
		Parent = self.Slot,
	}, {
		Create.Corner(Tokens.Radius.Key),
		Create.Stroke("Outline", 0.85),
	})

	self:Give(self.Hit.Activated:Connect(function()
		if self.Locked or not self.Window or not self.Window.Overlay then
			return
		end
		ColorDialog.new(self.Window, {
			Title = self.Title,
			Color = self.Color,
			Transparency = self.Transparency,
			OnApply = function(color, transparency)
				self:Update(color, transparency)
			end,
		})
	end))

	self:_render()
end

function Colorpicker:_render()
	self.Swatch.BackgroundColor3 = self.Color
	self.Swatch.BackgroundTransparency = self.Transparency or 0
	if self._autoDesc then
		self:SetDesc(self:_describe())
		self._autoDesc = true
	end
end

function Colorpicker:SetDesc(desc: string?)
	self._autoDesc = false
	Element.SetDesc(self, desc)
end

function Colorpicker:Update(color: Color3, transparency: number?, fireCallback: boolean?)
	self.Color = color
	if transparency ~= nil then
		self.Transparency = transparency
	end
	if self.Root then
		self:_render()
	end
	if fireCallback ~= false then
		self:Fire(self.Color, self.Transparency)
	end
end

return Colorpicker

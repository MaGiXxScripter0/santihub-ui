-- Кнопка-строка: [иконка] название/описание, справа шеврон (или своя иконка RightIcon).
local Class = require("../core/Class")
local Element = require("./Element")
local Icons = require("../core/Icons")

local Button = Class.extend(Element, "Button")
Button.Kind = "Button"

function Button:Build()
	self:BuildRow({ Interactive = true, Icon = self.Config.Icon })
	Icons.Image(self.Config.RightIcon or "chevron-right", 16, "TextMuted", { Parent = self.Slot })
	self:Give(self.Hit.Activated:Connect(function()
		if not self.Locked then
			self:Fire()
		end
	end))
end

return Button

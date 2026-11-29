-- Подсказка при наведении: тёмная плашка над курсором, появляется с задержкой.
-- element:Tooltip = "текст" в конфиге любого элемента.
local Class = require("../core/Class")
local Component = require("../core/Component")
local Create = require("../core/Create")
local Services = require("../core/Services")
local Tokens = require("../core/Tokens")

local UserInputService = Services.UserInputService

local DELAY = 0.35

local Tooltip = Class.extend(Component, "Tooltip")

function Tooltip:init(window: any)
	Component.init(self)
	self.Window = window
	self._token = 0

	local frame = Create.New("Frame", {
		Name = "Tooltip",
		AutomaticSize = Enum.AutomaticSize.XY,
		Size = UDim2.fromOffset(0, 0),
		AnchorPoint = Vector2.new(0, 1),
		Visible = false,
		ZIndex = 90,
		Theme = { BackgroundColor3 = "SurfaceHigh" },
		Parent = window.Overlay,
	}, {
		Create.Corner(Tokens.Radius.Field),
		Create.Stroke("Outline", 0.92),
		Create.Padding(6, 9, 6, 9),
	})
	self.Label = Create.Text({
		AutomaticSize = Enum.AutomaticSize.XY,
		Size = UDim2.fromOffset(0, 0),
		TextSize = Tokens.Text.Small,
		TextWrapped = true,
		LineHeight = 1.1,
		ZIndex = 91,
		Parent = frame,
	}, {
		Create.New("UISizeConstraint", { MaxSize = Vector2.new(220, math.huge) }),
	})
	self.Root = frame
end

-- Повесить подсказку на объект; коннекты живут, пока жив элемент.
function Tooltip:Attach(owner: any, target: GuiObject, text: string)
	owner:Give(target.MouseEnter:Connect(function()
		self._token += 1
		local token = self._token
		task.delay(DELAY, function()
			if token == self._token and not self.Destroyed and not owner.Destroyed then
				self:Show(text)
			end
		end)
	end))
	owner:Give(target.MouseLeave:Connect(function()
		self:Hide()
	end))
end

function Tooltip:Show(text: string)
	if self.Window.Closed then
		return
	end
	-- GetMouseLocation — экранные координаты с учётом верхней панели, как у ScreenGui с IgnoreGuiInset
	local mouse = UserInputService:GetMouseLocation()
	local scale = self.Window:GetScale()
	local origin = self.Window.Overlay.AbsolutePosition
	local position = (mouse - origin) / scale
	self.Label.Text = text
	self.Root.Position = UDim2.fromOffset(position.X + 10, position.Y - 10)
	self.Root.Visible = true
end

function Tooltip:Hide()
	self._token += 1
	if self.Root then
		self.Root.Visible = false
	end
end

return Tooltip

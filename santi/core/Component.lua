-- Базовый класс всех компонентов: свой Maid, корневой инстанс, уничтожение один раз.
local Class = require("./Class")
local Maid = require("./Maid")
local Signal = require("./Signal")

local Component = Class.extend(nil, "Component")

function Component:init()
	self.Maid = Maid.new()
	self.Destroyed = false
	self.Destroying = Signal.new()
	self.Root = nil :: GuiObject?
end

-- Положить в Maid компонента то, что надо убрать вместе с ним.
function Component:Give<T>(item: T): T
	return self.Maid:Give(item)
end

function Component:SetVisible(visible: boolean)
	if self.Root then
		self.Root.Visible = visible
	end
end

function Component:Destroy()
	if self.Destroyed then
		return
	end
	self.Destroyed = true
	self.Destroying:Fire()
	self.Maid:Clean()
	if self.Root then
		self.Root:Destroy()
		self.Root = nil
	end
	self.Destroying:DisconnectAll()
end

return Component

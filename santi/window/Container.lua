-- Общий родитель Tab и Section: хранит элементы и даёт методы Toggle, Slider, Dropdown, …
-- Наследник определяет _body() — куда класть строки.
local Class = require("../core/Class")
local Component = require("../core/Component")
local Registry = require("../elements/Registry")

local Container = Class.extend(Component, "Container")

function Container:init(window: any, tab: any)
	Component.init(self)
	self.Window = window
	self.Tab = tab
	self.Elements = {} :: { any }
	self._order = 0
end

function Container:_body(): Instance
	error(`{self.ClassName}: _body() не определён`)
end

-- Вызывается после добавления/удаления элемента (Tab прячет пустое состояние и т. п.).
function Container:_changed() end

function Container:_add(class: any, config: { [string]: any }?): any
	local element = class.new(self, config or {})
	self:_mount(element)
	return element
end

function Container:_mount(element: any)
	self._order += 1
	element.Root.LayoutOrder = self._order
	element.Root.Parent = self:_body()
	table.insert(self.Elements, element)
	self:_refreshDividers()
	if self.Window then
		self.Window:_indexElement(element)
	end
	self:_changed()
end

function Container:_removeElement(element: any)
	local index = table.find(self.Elements, element)
	if index then
		table.remove(self.Elements, index)
	end
	if self.Window then
		self.Window:_unindexElement(element)
	end
	if not self.Destroyed then
		self:_refreshDividers()
		self:_changed()
	end
end

-- Линия между строками: у всех видимых, кроме последней.
function Container:_refreshDividers()
	local last = nil
	for _, element in self.Elements do
		if element.Divider then
			element.Divider.Visible = true
		end
		if element.Root and element.Root.Visible then
			last = element
		end
	end
	if last and last.Divider then
		last.Divider.Visible = false
	end
end

-- Методы-фабрики: container:Toggle{...}, container:Slider{...} и т. д.
for name, class in Registry do
	Container[name] = function(self, config)
		return self:_add(class, config)
	end
end

function Container:Checkbox(config: { [string]: any })
	config.Type = "Checkbox"
	return self:_add(Registry.Toggle, config)
end

function Container:Textarea(config: { [string]: any })
	config.Type = "Textarea"
	return self:_add(Registry.Input, config)
end

function Container:Destroy()
	if self.Destroyed then
		return
	end
	for _, element in table.clone(self.Elements) do
		element:Destroy()
	end
	Component.Destroy(self)
end

return Container

-- Минимальная система классов: наследование, конструктор new → init, проверка типа.
--
--   local Toggle = Class.extend(Element, "Toggle")
--   function Toggle:init(parent, config)
--   	Element.init(self, parent, config) -- вызов родителя
--   end
--   local toggle = Toggle.new(parent, config)

local Class = {}

local Object = {}
Object.__index = Object
Object.ClassName = "Object"

function Object:init(...) end

function Object:IsA(className: string): boolean
	local class = getmetatable(self)
	while class do
		if class.ClassName == className then
			return true
		end
		class = class.super
	end
	return false
end

function Object.new(...)
	local self = setmetatable({}, Object)
	self:init(...)
	return self
end

Class.Object = Object

-- Новый класс-наследник. Методы ищутся по цепочке: класс → родитель → … → Object.
function Class.extend(base: any?, name: string): any
	local parent = base or Object
	local class = {}
	class.__index = class
	class.ClassName = name
	class.super = parent
	setmetatable(class, { __index = parent })

	function class.new(...)
		local self = setmetatable({}, class)
		self:init(...)
		return self
	end

	return class
end

return Class

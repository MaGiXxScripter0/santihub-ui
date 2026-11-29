-- Темы и привязка цветов. Компонент не хранит цвета: он говорит «BackgroundColor3 = Card»,
-- а Theme подставляет значение и обновляет его при смене темы.
local Signal = require("./Signal")
local Tokens = require("./Tokens")
local Santi = require("../themes/Santi")

local TweenService = game:GetService("TweenService")

export type Getter = (token: string) -> Color3
export type Binding = string | (Getter) -> any

local Theme = {}

Theme.Themes = { Santi = Santi } :: { [string]: { [string]: any } }
Theme.Current = Santi
Theme.Changed = Signal.new()

-- инстанс → { свойство → токен }; слабые ключи: удалённые инстансы уходят сами
local bindings: { [Instance]: { [string]: Binding } } = setmetatable({}, { __mode = "k" }) :: any

-- Цвет по токену: текущая тема → тема Santi (запасная) → маджента, чтобы пропуск был заметен.
function Theme.Color(token: string): Color3
	local value = Theme.Current[token]
	if value == nil then
		value = Santi[token]
	end
	if typeof(value) == "Color3" then
		return value
	end
	return Color3.fromRGB(255, 0, 255)
end

local function resolve(binding: Binding): any
	if typeof(binding) == "function" then
		return binding(Theme.Color)
	end
	return Theme.Color(binding :: string)
end

-- Привязать свойства инстанса к токенам темы.
function Theme.Bind(instance: Instance, map: { [string]: Binding })
	local current = bindings[instance]
	if not current then
		current = {}
		bindings[instance] = current
	end
	for property, binding in map do
		current[property] = binding
		;(instance :: any)[property] = resolve(binding)
	end
end

-- Сменить токен свойства (например, активная вкладка), с анимацией.
function Theme.Rebind(instance: Instance, property: string, binding: Binding, tween: TweenInfo?)
	local current = bindings[instance]
	if not current then
		current = {}
		bindings[instance] = current
	end
	current[property] = binding
	local value = resolve(binding)
	if tween and typeof(value) == "Color3" then
		TweenService:Create(instance, tween, { [property] = value }):Play()
	else
		(instance :: any)[property] = value
	end
end

function Theme.Unbind(instance: Instance, property: string?)
	if property then
		local current = bindings[instance]
		if current then
			current[property] = nil
		end
	else
		bindings[instance] = nil
	end
end

-- Добавить свою тему. Отсутствующие ключи берутся из Santi.
function Theme.Add(theme: { [string]: any })
	assert(typeof(theme.Name) == "string", "Theme.Add: у темы должно быть поле Name")
	Theme.Themes[theme.Name] = theme
	return theme
end

function Theme.Set(name: string): boolean
	local theme = Theme.Themes[name]
	if not theme then
		warn("[SantiUI] нет темы", name)
		return false
	end
	Theme.Current = theme
	for instance, map in bindings do
		if instance.Parent == nil then
			continue
		end
		local goal = {}
		for property, binding in map do
			local value = resolve(binding)
			if typeof(value) == "Color3" then
				goal[property] = value
			else
				(instance :: any)[property] = value
			end
		end
		if next(goal) then
			TweenService:Create(instance, Tokens.Motion.Theme, goal):Play()
		end
	end
	Theme.Changed:Fire(name)
	return true
end

function Theme.Get(): string
	return Theme.Current.Name
end

function Theme.List(): { string }
	local names = {}
	for name in Theme.Themes do
		table.insert(names, name)
	end
	table.sort(names)
	return names
end

return Theme

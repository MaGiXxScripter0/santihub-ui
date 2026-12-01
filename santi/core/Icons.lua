-- Иконки: набор lucide встроен в сборку (без загрузки по сети при старте).
-- Принимает имя lucide ("search"), "lucide:search", rbxassetid://…, rbxthumb://… или число.
local Create = require("./Create")
local Lucide = require("../icons/Lucide")

local Icons = {}

local custom: { [string]: string } = {}

function Icons.Get(icon: any): string?
	if icon == nil or icon == "" then
		return nil
	end
	if typeof(icon) == "number" then
		return "rbxassetid://" .. icon
	end
	if typeof(icon) ~= "string" then
		return nil
	end
	-- rbxthumb:// — миниатюры Roblox, например аватарка пользователя в User.Avatar
	if string.find(icon, "^rbxasset") or string.find(icon, "^rbxthumb:") or string.find(icon, "^http") then
		return icon
	end
	local name = string.gsub(icon, "^lucide:", "")
	return custom[name] or Lucide[name]
end

-- Добавить свои иконки: { имя = "rbxassetid://…" }.
function Icons.Add(map: { [string]: string | number })
	for name, value in map do
		custom[name] = if typeof(value) == "number" then "rbxassetid://" .. value else value
	end
end

-- ImageLabel с иконкой, цвет из темы (token) или явный (color).
function Icons.Image(icon: any, size: number, token: string?, props: { [string]: any }?): ImageLabel
	local base: { [string]: any } = {
		Name = "Icon",
		BackgroundTransparency = 1,
		Image = Icons.Get(icon) or "",
		Size = UDim2.fromOffset(size, size),
		ScaleType = Enum.ScaleType.Fit,
		Theme = { ImageColor3 = token or "Icon" },
	}
	for key, value in props or {} do
		base[key] = value
	end
	return Create.New("ImageLabel", base)
end

return Icons

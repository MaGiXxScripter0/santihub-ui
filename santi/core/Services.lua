-- Сервисы Roblox через cloneref (если экзекутор его даёт) и родитель для GUI.
local cloneref = (cloneref or clonereference or function(instance)
	return instance
end) :: (Instance) -> Instance

local Services = {}

local function service(name: string): any
	return cloneref(game:GetService(name))
end

Services.Players = service("Players")
Services.UserInputService = service("UserInputService")
Services.TweenService = service("TweenService")
Services.RunService = service("RunService")
Services.TextService = service("TextService")
Services.GuiService = service("GuiService")
Services.CoreGui = service("CoreGui")

-- Куда класть ScreenGui: gethui → CoreGui → PlayerGui.
function Services.GuiParent(): Instance
	local ok, hui = pcall(function()
		return (gethui :: any)()
	end)
	if ok and typeof(hui) == "Instance" then
		return hui
	end
	local okCore = pcall(function()
		return Services.CoreGui:GetChildren()
	end)
	if okCore then
		return Services.CoreGui
	end
	local player = Services.Players.LocalPlayer
	return player:WaitForChild("PlayerGui")
end

-- Название экзекутора для строки состояния, если он его сообщает.
function Services.ExecutorName(): string?
	local ok, name = pcall(function()
		return (identifyexecutor :: any)()
	end)
	if ok and typeof(name) == "string" then
		return name
	end
	return nil
end

function Services.IsTouch(): boolean
	local uis = Services.UserInputService
	return uis.TouchEnabled and not uis.KeyboardEnabled
end

return Services

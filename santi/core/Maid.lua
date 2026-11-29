-- Уборщик: собирает всё, что нужно убрать при уничтожении компонента
-- (коннекты, инстансы, функции, объекты с :Destroy()).
local Class = require("./Class")

local Maid = Class.extend(nil, "Maid")

function Maid:init()
	self._tasks = {}
end

function Maid:Give<T>(task: T): T
	table.insert(self._tasks, task)
	return task
end

local function clean(item: any)
	local kind = typeof(item)
	if kind == "function" then
		item()
	elseif kind == "RBXScriptConnection" then
		item:Disconnect()
	elseif kind == "Instance" then
		item:Destroy()
	elseif kind == "thread" then
		pcall(task.cancel, item)
	elseif kind == "table" then
		if typeof(item.Destroy) == "function" then
			item:Destroy()
		elseif typeof(item.Disconnect) == "function" then
			item:Disconnect()
		end
	end
end

function Maid:Clean()
	local tasks = self._tasks
	self._tasks = {}
	-- в обратном порядке: сначала то, что создано позже
	for index = #tasks, 1, -1 do
		local ok, err = pcall(clean, tasks[index])
		if not ok then
			warn("[SantiUI] Maid:", err)
		end
	end
end

Maid.Destroy = Maid.Clean

return Maid

-- Простой сигнал без BindableEvent: обработчики вызываются в отдельных потоках,
-- ошибка в одном не мешает остальным.
local Class = require("./Class")

local Connection = Class.extend(nil, "Connection")

function Connection:init(signal, handler)
	self._signal = signal
	self._handler = handler
	self.Connected = true
end

function Connection:Disconnect()
	if not self.Connected then
		return
	end
	self.Connected = false
	local list = self._signal._handlers
	local index = table.find(list, self)
	if index then
		table.remove(list, index)
	end
end

Connection.Destroy = Connection.Disconnect

local Signal = Class.extend(nil, "Signal")

function Signal:init()
	self._handlers = {}
end

function Signal:Connect(handler: (...any) -> ())
	local connection = Connection.new(self, handler)
	table.insert(self._handlers, connection)
	return connection
end

function Signal:Once(handler: (...any) -> ())
	local connection
	connection = self:Connect(function(...)
		connection:Disconnect()
		handler(...)
	end)
	return connection
end

function Signal:Fire(...)
	for _, connection in table.clone(self._handlers) do
		if connection.Connected then
			task.spawn(connection._handler, ...)
		end
	end
end

function Signal:Wait()
	local thread = coroutine.running()
	self:Once(function(...)
		task.spawn(thread, ...)
	end)
	return coroutine.yield()
end

function Signal:DisconnectAll()
	for _, connection in table.clone(self._handlers) do
		connection:Disconnect()
	end
end

Signal.Destroy = Signal.DisconnectAll

return Signal

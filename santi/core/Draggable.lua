-- Перетаскивание мышью и пальцем: тянем handle — двигается target.
-- Moved = true после сдвига больше порога: так кнопка отличает клик от перетаскивания.
local Class = require("./Class")
local Maid = require("./Maid")
local Signal = require("./Signal")
local Services = require("./Services")

local UserInputService = Services.UserInputService

local THRESHOLD = 4

local Draggable = Class.extend(nil, "Draggable")

function Draggable:init(handle: GuiObject, target: GuiObject)
	self.Handle = handle
	self.Target = target
	self.Enabled = true
	self.Moved = false
	self.Dragging = false
	self.Ended = Signal.new()
	self._maid = Maid.new()

	local activeInput: InputObject? = nil
	local startPointer = Vector2.zero
	local startPosition = target.Position

	self._maid:Give(handle.InputBegan:Connect(function(input: InputObject)
		if not self.Enabled or activeInput then
			return
		end
		local kind = input.UserInputType
		if kind ~= Enum.UserInputType.MouseButton1 and kind ~= Enum.UserInputType.Touch then
			return
		end
		activeInput = input
		self.Dragging = true
		self.Moved = false
		startPointer = Vector2.new(input.Position.X, input.Position.Y)
		startPosition = target.Position
	end))

	self._maid:Give(UserInputService.InputChanged:Connect(function(input: InputObject)
		if not activeInput then
			return
		end
		local kind = input.UserInputType
		local matches = (kind == Enum.UserInputType.MouseMovement and activeInput.UserInputType == Enum.UserInputType.MouseButton1)
			or input == activeInput
		if not matches then
			return
		end
		local delta = Vector2.new(input.Position.X, input.Position.Y) - startPointer
		if not self.Moved and delta.Magnitude < THRESHOLD then
			return
		end
		self.Moved = true
		target.Position = UDim2.new(
			startPosition.X.Scale,
			startPosition.X.Offset + delta.X,
			startPosition.Y.Scale,
			startPosition.Y.Offset + delta.Y
		)
	end))

	self._maid:Give(UserInputService.InputEnded:Connect(function(input: InputObject)
		if not activeInput then
			return
		end
		if input == activeInput or input.UserInputType == activeInput.UserInputType then
			activeInput = nil
			self.Dragging = false
			self.Ended:Fire(self.Moved)
		end
	end))
end

function Draggable:Destroy()
	self._maid:Clean()
	self.Ended:DisconnectAll()
end

return Draggable

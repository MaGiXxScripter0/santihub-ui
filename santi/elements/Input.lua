-- Поле ввода: название сверху, поле на всю ширину (Type = "Textarea" — многострочное).
-- Колбэк — при потере фокуса (или на каждый ввод, если Live = true).
-- Config: Value, Placeholder, Icon, Numeric, Validate(text) -> (ok, error).
-- API: Value, :Set(text, fireCallback), :SetError(message?).
local Class = require("../core/Class")
local Element = require("./Element")
local Create = require("../core/Create")
local Icons = require("../core/Icons")
local Theme = require("../core/Theme")
local Tokens = require("../core/Tokens")

local Input = Class.extend(Element, "Input")
Input.Kind = "Input"

function Input:init(container, config)
	self.Value = tostring(config.Value or config.Default or "")
	self.Multiline = config.Type == "Textarea"
	Element.init(self, container, config)
end

function Input:Build()
	self:BuildRow({ Stacked = true })

	local field = Create.New("Frame", {
		Name = "Field",
		Size = UDim2.new(1, 0, 0, if self.Multiline then 64 else Tokens.Size.Field),
		BackgroundTransparency = Tokens.Alpha.Field,
		Theme = { BackgroundColor3 = "Field" },
		Parent = self.Slot,
	}, {
		Create.Corner(Tokens.Radius.Field),
		Create.Padding(if self.Multiline then 8 else 0, 10, if self.Multiline then 8 else 0, 10),
		Create.List(Enum.FillDirection.Horizontal, 8, {
			VerticalAlignment = if self.Multiline then Enum.VerticalAlignment.Top else Enum.VerticalAlignment.Center,
		}),
	})
	self.FieldStroke = Create.Stroke("Outline", Tokens.Alpha.Outline)
	self.FieldStroke.Parent = field

	if self.Config.Icon then
		Icons.Image(self.Config.Icon, 14, "TextMuted", { LayoutOrder = 1, Parent = field })
	end

	local box = Create.New("TextBox", {
		Name = "Box",
		BackgroundTransparency = 1,
		Text = self.Value,
		PlaceholderText = self.Config.Placeholder or "",
		ClearTextOnFocus = self.Config.ClearTextOnFocus == true,
		MultiLine = self.Multiline,
		TextWrapped = self.Multiline,
		FontFace = Tokens.Font(),
		TextSize = Tokens.Text.Body,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = if self.Multiline then Enum.TextYAlignment.Top else Enum.TextYAlignment.Center,
		ClipsDescendants = true,
		Size = UDim2.fromScale(0, 1),
		LayoutOrder = 2,
		Theme = { TextColor3 = "Text", PlaceholderColor3 = "TextMuted" },
		Parent = field,
	}, {
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
	})
	self.Box = box
	self.Field = field

	self.ErrorLabel = Create.Text({
		Name = "Error",
		Text = "",
		Visible = false,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true,
		TextSize = Tokens.Text.Small,
		LayoutOrder = 3,
		Theme = { TextColor3 = "Danger" },
		Parent = self.Content,
	})

	self:Give(box.Focused:Connect(function()
		Theme.Rebind(self.FieldStroke, "Color", "Accent", Tokens.Motion.Hover)
		Create.Tween(self.FieldStroke, { Transparency = 0 }, Tokens.Motion.Hover)
	end))
	self:Give(box.FocusLost:Connect(function()
		self:_unfocusStyle()
		self:_commit(box.Text, true)
	end))
	if self.Config.Live then
		self:Give(box:GetPropertyChangedSignal("Text"):Connect(function()
			if box:IsFocused() then
				self:_commit(box.Text, true)
			end
		end))
	end
end

function Input:_unfocusStyle()
	local errored = self.ErrorLabel.Visible
	Theme.Rebind(self.FieldStroke, "Color", if errored then "Danger" else "Outline", Tokens.Motion.Hover)
	Create.Tween(self.FieldStroke, { Transparency = if errored then 0 else Tokens.Alpha.Outline }, Tokens.Motion.Hover)
end

function Input:_commit(text: string, fireCallback: boolean)
	if self.Locked then
		self.Box.Text = self.Value
		return
	end
	if self.Config.Numeric then
		local number = tonumber(text)
		if number == nil and text ~= "" then
			self.Box.Text = self.Value
			return
		end
	end
	local validate = self.Config.Validate
	if validate then
		local ok, message = validate(text)
		self:SetError(if ok then nil else (message or "Invalid value"))
		if not ok then
			return
		end
	end
	local changed = text ~= self.Value
	self.Value = text
	if changed and fireCallback then
		self:Fire(if self.Config.Numeric then tonumber(text) else text)
	end
end

function Input:Set(text: any, fireCallback: boolean?)
	local value = tostring(text or "")
	if self.Box then
		self.Box.Text = value
	end
	self:_commit(value, fireCallback ~= false)
end

function Input:SetPlaceholder(text: string)
	if self.Box then
		self.Box.PlaceholderText = text
	end
end

function Input:SetError(message: string?)
	if not self.ErrorLabel then
		return
	end
	self.ErrorLabel.Text = message or ""
	self.ErrorLabel.Visible = message ~= nil
	if not self.Box:IsFocused() then
		self:_unfocusStyle()
	end
end

return Input

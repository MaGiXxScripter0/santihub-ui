-- Выпадающий список: плашка с выбранным значением справа, меню — в слое оверлеев.
-- Config: Values ({ "A", { Title, Icon, Desc, Locked } }), Value, Multi, AllowNone, Search.
-- Как в WindUI, колбэк вызывается и при создании (FireOnCreate = false — отключить).
-- API: Value, :Select(value), :Refresh(values), :Open(), :Close().
local Class = require("../core/Class")
local Element = require("./Element")
local Menu = require("../overlays/Menu")
local Create = require("../core/Create")
local Icons = require("../core/Icons")
local Theme = require("../core/Theme")
local Tokens = require("../core/Tokens")

local Dropdown = Class.extend(Element, "Dropdown")
Dropdown.Kind = "Dropdown"

local function normalize(values: { any }): { any }
	local items = {}
	for _, value in values or {} do
		if typeof(value) == "table" then
			table.insert(items, {
				Title = tostring(value.Title or value.Name or value[1]),
				Desc = value.Desc,
				Icon = value.Icon,
				Locked = value.Locked,
			})
		else
			table.insert(items, { Title = tostring(value) })
		end
	end
	return items
end

function Dropdown:init(container, config)
	self.Multi = config.Multi == true
	self.AllowNone = config.AllowNone == true or self.Multi
	self.Items = normalize(config.Values)
	local value = config.Value or config.Default
	if self.Multi then
		self.Value = if typeof(value) == "table" then table.clone(value) else (if value ~= nil then { value } else {})
	else
		self.Value = value
		if self.Value == nil and not self.AllowNone and self.Items[1] then
			self.Value = self.Items[1].Title
		end
	end
	Element.init(self, container, config)
	if config.FireOnCreate ~= false then
		self:Fire(self:_callbackValue())
	end
end

function Dropdown:Build()
	self:BuildRow({ Interactive = true })

	local pill = Create.New("Frame", {
		Name = "Select",
		Size = UDim2.fromOffset(0, Tokens.Size.Control),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = Tokens.Alpha.Field,
		Theme = { BackgroundColor3 = "Field" },
		Parent = self.Slot,
	}, {
		Create.Corner(Tokens.Radius.Field),
		Create.Padding(0, 8, 0, 10),
		Create.List(Enum.FillDirection.Horizontal, 6, { VerticalAlignment = Enum.VerticalAlignment.Center }),
	})
	self.Stroke = Create.Stroke("Outline", Tokens.Alpha.Outline)
	self.Stroke.Parent = pill
	self.ValueLabel = Create.Text({
		Name = "Value",
		Size = UDim2.fromScale(0, 1),
		AutomaticSize = Enum.AutomaticSize.X,
		TextSize = Tokens.Text.Small,
		TextTruncate = Enum.TextTruncate.AtEnd,
		LayoutOrder = 1,
		Parent = pill,
	}, {
		Create.New("UISizeConstraint", { MaxSize = Vector2.new(150, math.huge) }),
	})
	-- «+N» для мультивыбора
	self.MoreTag = Create.New("Frame", {
		Name = "More",
		Size = UDim2.fromOffset(0, 18),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 0.84,
		Visible = false,
		LayoutOrder = 2,
		Theme = { BackgroundColor3 = "Accent" },
		Parent = pill,
	}, {
		Create.Corner(Tokens.Radius.Pill),
		Create.Padding(0, 6, 0, 6),
	})
	self.MoreLabel = Create.Text({
		Size = UDim2.fromScale(0, 1),
		AutomaticSize = Enum.AutomaticSize.X,
		TextSize = Tokens.Text.Caption,
		FontFace = Tokens.Font(Tokens.Weight.Medium),
		Theme = { TextColor3 = "AccentText" },
		Parent = self.MoreTag,
	})
	self.Chevron = Icons.Image("chevron-down", 13, "TextMuted", { LayoutOrder = 3, Parent = pill })
	self.Pill = pill

	self:Give(self.Hit.Activated:Connect(function()
		if self.Locked then
			return
		end
		if self.Menu then
			self:Close()
		else
			self:Open()
		end
	end))

	self:_render()
end

function Dropdown:_selectedSet(): { [string]: boolean }
	local set = {}
	if self.Multi then
		for _, title in self.Value do
			set[tostring(title)] = true
		end
	elseif self.Value ~= nil then
		set[tostring(self.Value)] = true
	end
	return set
end

function Dropdown:_callbackValue(): any
	if self.Multi then
		return table.clone(self.Value)
	end
	return self.Value
end

function Dropdown:_render()
	if not self.ValueLabel then
		return
	end
	local text, extra = "", 0
	if self.Multi then
		local count = #self.Value
		if count == 0 then
			text = "None"
		else
			local shown = {}
			for index = 1, math.min(count, 2) do
				table.insert(shown, tostring(self.Value[index]))
			end
			text = table.concat(shown, ", ")
			extra = count - #shown
		end
	else
		text = if self.Value ~= nil then tostring(self.Value) else "None"
	end
	self.ValueLabel.Text = text
	Theme.Rebind(self.ValueLabel, "TextColor3", if text == "None" then "TextMuted" else "Text")
	self.MoreTag.Visible = extra > 0
	self.MoreLabel.Text = `+{extra}`
end

function Dropdown:_focusStyle(open: boolean)
	Theme.Rebind(self.Stroke, "Color", if open then "Accent" else "Outline", Tokens.Motion.Hover)
	Create.Tween(self.Stroke, { Transparency = if open then 0 else Tokens.Alpha.Outline }, Tokens.Motion.Hover)
	Create.Tween(self.Chevron, { Rotation = if open then 180 else 0 }, Tokens.Motion.Switch)
end

function Dropdown:_pick(title: string)
	if self.Multi then
		local index = table.find(self.Value, title)
		if index then
			table.remove(self.Value, index)
		else
			table.insert(self.Value, title)
		end
	else
		if self.Value == title and self.AllowNone then
			self.Value = nil
		else
			self.Value = title
		end
	end
	self:_render()
	self:Fire(self:_callbackValue())
end

function Dropdown:Open()
	if self.Menu or not self.Window or not self.Window.Overlay then
		return
	end
	self.Menu = Menu.new(self.Window, self.Pill, {
		Items = self.Items,
		Multi = self.Multi,
		Selected = self:_selectedSet(),
		Search = self.Config.Search,
		Width = math.max(self.Pill.AbsoluteSize.X / self.Window:GetScale(), if self.Multi then 240 else 200),
		OnPick = function(title)
			self:_pick(title)
			if self.Menu then
				-- меню держит ссылку на набор выбранных: обновляем его на месте
				local selected = self.Menu.Options.Selected
				table.clear(selected)
				for key in self:_selectedSet() do
					selected[key] = true
				end
			end
		end,
		OnClear = function()
			if self.Multi then
				table.clear(self.Value)
				table.clear(self.Menu.Options.Selected)
				self:_render()
				self:Fire(self:_callbackValue())
			end
		end,
		OnClose = function()
			self.Menu = nil
			if not self.Destroyed then
				self:_focusStyle(false)
			end
		end,
	})
	self:_focusStyle(true)
end

function Dropdown:Close()
	if self.Menu then
		self.Menu:Destroy()
	end
end

-- Выбрать значение (строку или список для Multi) и вызвать колбэк.
function Dropdown:Select(value: any, fireCallback: boolean?)
	if self.Multi then
		self.Value = if typeof(value) == "table" then table.clone(value) else { value }
	else
		self.Value = value
	end
	self:_render()
	if fireCallback ~= false then
		self:Fire(self:_callbackValue())
	end
end

-- Заменить список значений; выбранные, которых больше нет, снимаются.
function Dropdown:Refresh(values: { any })
	self.Items = normalize(values)
	local exists = {}
	for _, item in self.Items do
		exists[item.Title] = true
	end
	if self.Multi then
		local kept = {}
		for _, title in self.Value do
			if exists[tostring(title)] then
				table.insert(kept, title)
			end
		end
		self.Value = kept
	elseif self.Value ~= nil and not exists[tostring(self.Value)] then
		self.Value = if self.AllowNone or not self.Items[1] then nil else self.Items[1].Title
	end
	self:Close()
	self:_render()
end

Dropdown.SetValues = Dropdown.Refresh

function Dropdown:Destroy()
	self:Close()
	Element.Destroy(self)
end

return Dropdown

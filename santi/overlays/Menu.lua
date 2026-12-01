-- Выпадающее меню (для Dropdown): лежит в слое оверлеев окна, не обрезается карточкой.
-- Поиск по пунктам, мультивыбор с галочками и строкой «N selected · Clear», закрытие кликом мимо.
local Class = require("../core/Class")
local Component = require("../core/Component")
local Create = require("../core/Create")
local Icons = require("../core/Icons")
local Theme = require("../core/Theme")
local Tokens = require("../core/Tokens")

local Menu = Class.extend(Component, "Menu")

export type Item = { Title: string, Desc: string?, Icon: any?, Locked: boolean? }

export type MenuOptions = {
	Items: { Item },
	Multi: boolean?,
	Selected: { [string]: boolean },
	Search: boolean?,
	Width: number?,
	OnPick: (title: string) -> (),
	OnClear: (() -> ())?,
	OnClose: (() -> ())?,
}

local OPTION = 32
local MAX_HEIGHT = 260

function Menu:init(window: any, anchor: GuiObject, options: MenuOptions)
	Component.init(self)
	self.Window = window
	self.Options = options
	self.Query = ""
	self.Rows = {}

	local layer = window.Overlay

	-- клик мимо меню закрывает его
	local backdrop = Create.Hitbox({ Name = "MenuBackdrop", ZIndex = 50, Parent = layer })
	self:Give(backdrop)
	self:Give(backdrop.Activated:Connect(function()
		self:Destroy()
	end))

	local width = options.Width or math.max(anchor.AbsoluteSize.X / window:GetScale(), 200)
	-- обёртка без раскладки: в ней тень и сама панель (тень не должна попасть в UIListLayout)
	local holder = Create.Frame({
		Name = "Menu",
		Size = UDim2.fromOffset(width, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		ZIndex = 51,
		Parent = layer,
	})
	self.Root = holder
	Create.Shadow(24, 0.5, 50).Parent = holder
	local panel = Create.New("Frame", {
		Name = "Panel",
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		ZIndex = 51,
		Theme = { BackgroundColor3 = "Surface" },
		Parent = holder,
	}, {
		Create.Corner(12),
		Create.Stroke("Outline", 0.92),
		Create.Padding(5),
		Create.List(Enum.FillDirection.Vertical, 2),
	})
	self.Panel = panel

	if options.Search or #options.Items > 7 then
		self:_buildSearch(panel)
	end

	local list = Create.New("ScrollingFrame", {
		Name = "Items",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 0),
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 3,
		ScrollBarImageTransparency = Tokens.Alpha.Scrollbar,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		LayoutOrder = 2,
		ZIndex = 52,
		Parent = panel,
	}, {
		Create.List(Enum.FillDirection.Vertical, 2),
	})
	self.List = list

	for index, item in options.Items do
		self:_buildRow(item, index)
	end

	if options.Multi then
		self:_buildFooter(panel)
	end

	self:_refresh()
	self:_position(anchor)
	self:_animateIn()
	self:Give(window.Destroying:Connect(function()
		self:Destroy()
	end))
end

function Menu:_buildSearch(panel: Frame)
	local field = Create.New("Frame", {
		Name = "Search",
		Size = UDim2.new(1, 0, 0, 30),
		BackgroundTransparency = 0.96,
		LayoutOrder = 1,
		ZIndex = 52,
		Theme = { BackgroundColor3 = "Field" },
		Parent = panel,
	}, {
		Create.Corner(Tokens.Radius.Field),
		Create.Padding(0, 10, 0, 10),
		Create.List(Enum.FillDirection.Horizontal, 8, { VerticalAlignment = Enum.VerticalAlignment.Center }),
		Icons.Image("search", 13, "TextMuted", { ZIndex = 53, LayoutOrder = 1 }),
	})
	local box = Create.New("TextBox", {
		BackgroundTransparency = 1,
		Text = "",
		PlaceholderText = "Search…",
		ClearTextOnFocus = false,
		FontFace = Tokens.Font(),
		TextSize = Tokens.Text.Small,
		TextXAlignment = Enum.TextXAlignment.Left,
		Size = UDim2.fromScale(0, 1),
		LayoutOrder = 2,
		ZIndex = 53,
		Theme = { TextColor3 = "Text", PlaceholderColor3 = "TextMuted" },
		Parent = field,
	}, {
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
	})
	self:Give(box:GetPropertyChangedSignal("Text"):Connect(function()
		self.Query = string.lower(box.Text)
		self:_filter()
	end))
end

function Menu:_buildRow(item: Item, index: number)
	local options = self.Options
	local row = Create.New("TextButton", {
		Name = item.Title,
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.new(1, 0, 0, OPTION),
		BackgroundTransparency = 1,
		LayoutOrder = index,
		ZIndex = 53,
		Theme = { BackgroundColor3 = "Outline" },
		Parent = self.List,
	}, {
		Create.Corner(Tokens.Radius.Option),
		Create.Padding(0, 9, 0, 9),
		Create.List(Enum.FillDirection.Horizontal, 9, { VerticalAlignment = Enum.VerticalAlignment.Center }),
	})

	local check = nil
	if options.Multi then
		check = Create.New("Frame", {
			Name = "Check",
			Size = UDim2.fromOffset(16, 16),
			LayoutOrder = 1,
			ZIndex = 54,
			Theme = { BackgroundColor3 = "Accent" },
			Parent = row,
		}, {
			Create.Corner(Tokens.Radius.Small),
			Create.Stroke("Outline", 0.75, 1.5),
			Icons.Image("check", 10, "Knob", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				ZIndex = 55,
			}),
		})
	end
	if item.Icon then
		Icons.Image(item.Icon, 15, "Icon", { LayoutOrder = 2, ZIndex = 54, Parent = row })
	end
	local label = Create.Text({
		Name = "Label",
		Text = item.Title,
		Size = UDim2.fromScale(0, 1),
		TextTruncate = Enum.TextTruncate.AtEnd,
		LayoutOrder = 3,
		ZIndex = 54,
		Theme = { TextColor3 = if item.Locked then "TextDisabled" else "TextSoft" },
		Parent = row,
	}, {
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
	})
	label:SetAttribute("Locked", item.Locked == true)
	local mark = nil
	if item.Locked then
		Create.Text({
			Text = "Locked",
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromScale(0, 1),
			TextSize = Tokens.Text.Small,
			LayoutOrder = 4,
			ZIndex = 54,
			Theme = { TextColor3 = "TextDisabled" },
			Parent = row,
		})
	elseif not options.Multi then
		mark = Icons.Image("check", 14, "Accent", { LayoutOrder = 4, ZIndex = 54, Parent = row })
	end

	self:Give(row.MouseEnter:Connect(function()
		if not item.Locked then
			Create.Tween(row, { BackgroundTransparency = Tokens.Alpha.Selected }, Tokens.Motion.Hover)
		end
	end))
	self:Give(row.MouseLeave:Connect(function()
		self:_paintRow(item.Title, row, label)
	end))
	self:Give(row.Activated:Connect(function()
		if item.Locked then
			return
		end
		options.OnPick(item.Title)
		if options.Multi then
			self:_refresh()
		else
			self:Destroy()
		end
	end))

	table.insert(self.Rows, { title = item.Title, row = row, check = check, mark = mark, label = label, item = item })
end

function Menu:_paintRow(title: string, row: TextButton, label: TextLabel)
	local selected = self.Options.Selected[title] == true
	Create.Tween(row, {
		BackgroundTransparency = if selected and not self.Options.Multi then Tokens.Alpha.Selected else 1,
	}, Tokens.Motion.Hover)
	if not label:GetAttribute("Locked") then
		Theme.Rebind(label, "TextColor3", if selected then "Text" else "TextSoft")
	end
end

function Menu:_buildFooter(panel: Frame)
	Create.New("Frame", {
		Name = "Line",
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundTransparency = Tokens.Alpha.Divider,
		LayoutOrder = 3,
		ZIndex = 52,
		Theme = { BackgroundColor3 = "Outline" },
		Parent = panel,
	})
	local footer = Create.Frame({
		Name = "Footer",
		Size = UDim2.new(1, 0, 0, OPTION),
		LayoutOrder = 4,
		ZIndex = 52,
		Parent = panel,
	}, {
		Create.Padding(0, 9, 0, 9),
	})
	self.CountLabel = Create.Text({
		Size = UDim2.fromScale(0.6, 1),
		TextSize = Tokens.Text.Small,
		ZIndex = 53,
		Theme = { TextColor3 = "TextMuted" },
		Parent = footer,
	})
	local clear = Create.New("TextButton", {
		Text = "Clear",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.fromScale(0.4, 1),
		FontFace = Tokens.Font(),
		TextSize = Tokens.Text.Small,
		TextXAlignment = Enum.TextXAlignment.Right,
		ZIndex = 53,
		Theme = { TextColor3 = "TextSoft" },
		Parent = footer,
	})
	self:Give(clear.Activated:Connect(function()
		if self.Options.OnClear then
			self.Options.OnClear()
		end
		self:_refresh()
	end))
end

function Menu:_refresh()
	local count = 0
	for _, entry in self.Rows do
		local selected = self.Options.Selected[entry.title] == true
		if selected then
			count += 1
		end
		if entry.check then
			entry.check.BackgroundTransparency = if selected then 0 else 1
			local stroke = entry.check:FindFirstChildOfClass("UIStroke")
			if stroke then
				stroke.Transparency = if selected then 1 else 0.75
			end
			local icon = entry.check:FindFirstChild("Icon") :: ImageLabel?
			if icon then
				icon.ImageTransparency = if selected then 0 else 1
			end
		end
		if entry.mark then
			entry.mark.Visible = selected
		end
		if not entry.item.Locked then
			self:_paintRow(entry.title, entry.row, entry.label)
		end
	end
	if self.CountLabel then
		self.CountLabel.Text = `{count} selected`
	end
end

function Menu:_filter()
	local query = self.Query
	for _, entry in self.Rows do
		entry.row.Visible = query == "" or string.find(string.lower(entry.title), query, 1, true) ~= nil
	end
	self:_fitHeight()
end

function Menu:_fitHeight()
	local visible = 0
	for _, entry in self.Rows do
		if entry.row.Visible then
			visible += 1
		end
	end
	local height = math.min(visible * (OPTION + 2), MAX_HEIGHT)
	self.List.Size = UDim2.new(1, 0, 0, math.max(height, OPTION))
end

-- Под якорем, по правому краю; не помещается снизу — открываем вверх.
function Menu:_position(anchor: GuiObject)
	self:_fitHeight()
	local window = self.Window
	local scale = window:GetScale()
	local origin = window.Overlay.AbsolutePosition
	local layerSize = window.Overlay.AbsoluteSize / scale
	local position = (anchor.AbsolutePosition - origin) / scale
	local size = anchor.AbsoluteSize / scale
	local holder = self.Root :: Frame
	local panel = self.Panel :: Frame
	local width = holder.Size.X.Offset

	-- высота меню до первой отрисовки неизвестна: считаем сами
	local height = self.List.Size.Y.Offset + 10
	if self.Options.Multi then
		height += OPTION + 5
	end
	if panel:FindFirstChild("Search") then
		height += 32
	end

	local x = math.clamp(position.X + size.X - width, 8, math.max(layerSize.X - width - 8, 8))
	local y = position.Y + size.Y + 6
	if y + height > layerSize.Y - 8 then
		y = math.max(position.Y - height - 6, 8)
	end
	holder.Position = UDim2.fromOffset(x, y)
	self._openedUp = y < position.Y
end

-- Появление: меню выезжает на 8 px от якоря и чуть «распрямляется» по масштабу.
function Menu:_animateIn()
	local holder = self.Root :: Frame
	local final = holder.Position
	local scale = Create.New("UIScale", { Scale = 0.94, Parent = holder })
	holder.Position = final + UDim2.fromOffset(0, if self._openedUp then 8 else -8)
	Create.Tween(scale, { Scale = 1 }, Tokens.Motion.Pop)
	Create.Tween(holder, { Position = final }, Tokens.Motion.Slide)
end

function Menu:Destroy()
	if self.Destroyed then
		return
	end
	local onClose = self.Options.OnClose
	Component.Destroy(self)
	if onClose then
		onClose()
	end
end

return Menu

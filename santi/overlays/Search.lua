-- Поиск по элементам окна: поле сверху, результаты сгруппированы по вкладкам,
-- совпадение подсвечено. ↑↓ — выбор, Enter — перейти, Esc — закрыть.
local Class = require("../core/Class")
local Component = require("../core/Component")
local Create = require("../core/Create")
local Icons = require("../core/Icons")
local Services = require("../core/Services")
local Theme = require("../core/Theme")
local Tokens = require("../core/Tokens")

local UserInputService = Services.UserInputService

local Search = Class.extend(Component, "Search")

local WIDTH = 460
local ROW = 32
local MAX_RESULTS = 40

local function escape(text: string): string
	return (string.gsub(string.gsub(string.gsub(text, "&", "&amp;"), "<", "&lt;"), ">", "&gt;"))
end

-- Название с подсвеченным совпадением (RichText).
local function highlight(title: string, query: string): string
	if query == "" then
		return escape(title)
	end
	local start, finish = string.find(string.lower(title), query, 1, true)
	if not start then
		return escape(title)
	end
	local color = Theme.Color("AccentText"):ToHex()
	return escape(string.sub(title, 1, start - 1))
		.. `<font color="#{color}">`
		.. escape(string.sub(title, start, finish))
		.. "</font>"
		.. escape(string.sub(title, finish + 1))
end

function Search:init(window: any)
	Component.init(self)
	self.Window = window
	self.Results = {} :: { any }
	self.Selected = 1

	local dim = Create.New("TextButton", {
		Name = "Search",
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 0.45,
		Theme = { BackgroundColor3 = "Overlay" },
		Parent = window.DialogLayer,
	}, {
		Create.Corner(window.LayoutClass.Radius),
	})
	self.Root = dim
	self:Give(dim.Activated:Connect(function()
		self:Destroy()
	end))

	local holder = Create.Frame({
		Name = "Holder",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 40),
		Size = UDim2.new(1, -40, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = dim,
	}, {
		Create.New("UISizeConstraint", { MaxSize = Vector2.new(WIDTH, math.huge) }),
	})
	Create.Shadow(30, 0.45, 0).Parent = holder
	local card = Create.New("Frame", {
		Name = "Card",
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Active = true,
		Theme = { BackgroundColor3 = "Surface" },
		Parent = holder,
	}, {
		Create.Corner(Tokens.Radius.Card),
		Create.Stroke("Outline", 0.92),
		Create.List(Enum.FillDirection.Vertical, 0),
	})

	-- строка ввода
	local inputRow = Create.Frame({
		Name = "Input",
		Size = UDim2.new(1, 0, 0, 48),
		LayoutOrder = 1,
		Parent = card,
	})
	Create.New("Frame", {
		BorderSizePixel = 0,
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundTransparency = Tokens.Alpha.Divider,
		Theme = { BackgroundColor3 = "Outline" },
		Parent = inputRow,
	})
	local inputLine = Create.Frame({ Size = UDim2.fromScale(1, 1), Parent = inputRow }, {
		Create.Padding(0, 14, 0, 14),
		Create.List(Enum.FillDirection.Horizontal, 10, { VerticalAlignment = Enum.VerticalAlignment.Center }),
		Icons.Image("search", 16, "TextMuted", { LayoutOrder = 1 }),
	})
	local box = Create.New("TextBox", {
		BackgroundTransparency = 1,
		Text = "",
		PlaceholderText = "Search features…",
		ClearTextOnFocus = false,
		FontFace = Tokens.Font(),
		TextSize = Tokens.Text.Large,
		TextXAlignment = Enum.TextXAlignment.Left,
		Size = UDim2.fromScale(0, 1),
		LayoutOrder = 2,
		Theme = { TextColor3 = "Text", PlaceholderColor3 = "TextMuted" },
		Parent = inputLine,
	}, {
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
	})
	self.Box = box
	Create.New("Frame", {
		Size = UDim2.fromOffset(0, 18),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		LayoutOrder = 3,
		Parent = inputLine,
	}, {
		Create.Corner(5),
		Create.Stroke("Outline", 0.9),
		Create.Padding(0, 6, 0, 6),
		Create.Text({
			Text = "Esc",
			Size = UDim2.fromScale(0, 1),
			AutomaticSize = Enum.AutomaticSize.X,
			TextSize = Tokens.Text.Caption,
			Theme = { TextColor3 = "TextMuted" },
		}),
	})

	-- результаты
	self.List = Create.New("ScrollingFrame", {
		Name = "Results",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 0),
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ScrollBarThickness = 3,
		ScrollBarImageTransparency = Tokens.Alpha.Scrollbar,
		LayoutOrder = 2,
		Parent = card,
	}, {
		Create.Padding(8),
		Create.List(Enum.FillDirection.Vertical, 2),
	})

	-- подсказка внизу
	local footer = Create.Frame({
		Name = "Footer",
		Size = UDim2.new(1, 0, 0, 36),
		LayoutOrder = 3,
		Visible = not Services.IsTouch(),
		Parent = card,
	}, {
		Create.New("Frame", {
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundTransparency = Tokens.Alpha.Divider,
			Theme = { BackgroundColor3 = "Outline" },
		}),
	})
	Create.Frame({ Size = UDim2.fromScale(1, 1), Parent = footer }, {
		Create.Padding(0, 14, 0, 14),
		Create.List(Enum.FillDirection.Horizontal, 14, { VerticalAlignment = Enum.VerticalAlignment.Center }),
		Create.Text({ Text = "↑↓ to move", AutomaticSize = Enum.AutomaticSize.XY, TextSize = Tokens.Text.Small, Theme = { TextColor3 = "TextMuted" } }),
		Create.Text({ Text = "Enter to open", AutomaticSize = Enum.AutomaticSize.XY, TextSize = Tokens.Text.Small, Theme = { TextColor3 = "TextMuted" } }),
	})

	self:Give(box:GetPropertyChangedSignal("Text"):Connect(function()
		self:_update(box.Text)
	end))
	self:Give(box.FocusLost:Connect(function(enter: boolean)
		if enter then
			self:_open(self.Results[self.Selected])
		end
	end))
	self:Give(UserInputService.InputBegan:Connect(function(input: InputObject)
		local key = input.KeyCode
		if key == Enum.KeyCode.Escape then
			self:Destroy()
		elseif key == Enum.KeyCode.Down then
			self:_move(1)
		elseif key == Enum.KeyCode.Up then
			self:_move(-1)
		end
	end))
	self:Give(window.Destroying:Connect(function()
		self:Destroy()
	end))

	self:_update("")
	task.defer(function()
		if not self.Destroyed then
			box:CaptureFocus()
		end
	end)
end

function Search:_update(text: string)
	local query = string.lower((string.gsub(text, "^%s+", "")))
	for _, child in self.List:GetChildren() do
		if child:IsA("GuiObject") then
			child:Destroy()
		end
	end
	table.clear(self.Results)
	self.Rows = {}

	-- группируем по вкладкам в порядке вкладок
	local order = 0
	local count = 0
	for _, tab in self.Window.Tabs do
		local hits = {}
		for _, element in self.Window.Index do
			if element.Tab == tab and not element.Destroyed then
				local haystack = element:SearchText()
				if haystack ~= "" and (query == "" or string.find(haystack, query, 1, true)) then
					table.insert(hits, element)
				end
			end
		end
		if #hits > 0 and count < MAX_RESULTS then
			order += 1
			Create.Text({
				Text = tab.Title,
				Size = UDim2.new(1, 0, 0, 24),
				TextSize = Tokens.Text.Small,
				TextYAlignment = Enum.TextYAlignment.Bottom,
				LayoutOrder = order,
				Theme = { TextColor3 = "TextMuted" },
				Parent = self.List,
			}, {
				Create.Padding(0, 8, 4, 8),
			})
			for _, element in hits do
				if count >= MAX_RESULTS then
					break
				end
				count += 1
				order += 1
				self:_row(element, tab, query, order)
			end
		end
	end

	if count == 0 then
		Create.Text({
			Text = if query == "" then "Nothing to search yet." else "No results.",
			Size = UDim2.new(1, 0, 0, 44),
			TextXAlignment = Enum.TextXAlignment.Center,
			Theme = { TextColor3 = "TextMuted" },
			Parent = self.List,
		})
	end
	local height = math.min(count * (ROW + 2) + (order - count) * 26 + 16, 320)
	self.List.Size = UDim2.new(1, 0, 0, math.max(height, 60))
	self.Selected = 1
	self:_paint()
end

function Search:_row(element: any, tab: any, query: string, order: number)
	local row = Create.New("TextButton", {
		Name = element.Title,
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.new(1, 0, 0, ROW),
		BackgroundTransparency = 1,
		LayoutOrder = order,
		Theme = { BackgroundColor3 = "Accent" },
		Parent = self.List,
	}, {
		Create.Corner(Tokens.Radius.Option),
		Create.Padding(0, 9, 0, 9),
		Create.List(Enum.FillDirection.Horizontal, 9, { VerticalAlignment = Enum.VerticalAlignment.Center }),
	})
	local stroke = Create.Stroke("Accent", 1)
	stroke.Parent = row
	local icon = Icons.Image(tab.Icon or "circle", 15, "Icon", { LayoutOrder = 1, Parent = row })
	Create.Text({
		Text = highlight(element.Title, query),
		RichText = true,
		Size = UDim2.fromScale(0, 1),
		TextTruncate = Enum.TextTruncate.AtEnd,
		LayoutOrder = 2,
		Theme = { TextColor3 = "TextSoft" },
		Parent = row,
	}, {
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
	})
	Create.Text({
		Text = element.Kind,
		Size = UDim2.fromScale(0, 1),
		AutomaticSize = Enum.AutomaticSize.X,
		TextSize = Tokens.Text.Small,
		LayoutOrder = 3,
		Theme = { TextColor3 = "TextMuted" },
		Parent = row,
	})
	table.insert(self.Results, element)
	local index = #self.Results
	table.insert(self.Rows, { row = row, stroke = stroke, icon = icon })
	row.MouseEnter:Connect(function()
		self.Selected = index
		self:_paint()
	end)
	row.Activated:Connect(function()
		self:_open(element)
	end)
end

function Search:_paint()
	for index, entry in self.Rows or {} do
		local active = index == self.Selected
		entry.row.BackgroundTransparency = if active then 0.9 else 1
		entry.stroke.Transparency = if active then 0.55 else 1
		Theme.Rebind(entry.icon, "ImageColor3", if active then "AccentText" else "Icon")
	end
end

function Search:_move(delta: number)
	local count = #self.Results
	if count == 0 then
		return
	end
	self.Selected = (self.Selected - 1 + delta) % count + 1
	self:_paint()
	local entry = self.Rows[self.Selected]
	if entry then
		local list = self.List
		local scale = self.Window:GetScale()
		local top = (entry.row.AbsolutePosition.Y - list.AbsolutePosition.Y) / scale + list.CanvasPosition.Y
		local view = list.AbsoluteSize.Y / scale
		if top < list.CanvasPosition.Y then
			list.CanvasPosition = Vector2.new(0, top - 8)
		elseif top + ROW > list.CanvasPosition.Y + view then
			list.CanvasPosition = Vector2.new(0, top + ROW - view + 8)
		end
	end
end

function Search:_open(element: any?)
	if not element then
		return
	end
	self:Destroy()
	self.Window:Reveal(element)
end

return Search

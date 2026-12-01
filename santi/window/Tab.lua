-- Вкладка: кнопка в панели навигации (её рисует Layout) и страница с карточками.
-- Карточки раскладываются в две колонки (если окно широкое); Side = "Wide" — на всю ширину.
-- Элементы, добавленные прямо во вкладку, попадают в неявную карточку без заголовка.
-- Config: Title, Icon, Desc, Badge, Locked.
local Class = require("../core/Class")
local Container = require("./Container")
local Section = require("./Section")
local Create = require("../core/Create")
local Icons = require("../core/Icons")
local Tokens = require("../core/Tokens")

local Tab = Class.extend(Container, "Tab")

function Tab:init(window: any, config: { [string]: any })
	Container.init(self, window, nil)
	self.Tab = self
	self.Config = config
	self.Title = config.Title or "Tab"
	self.Icon = config.Icon
	self.Desc = config.Desc
	self.Locked = config.Locked == true
	self.Group = config.Group
	self.Sections = {} :: { any }
	self.Selected = false
	self._blocks = 0
	self._implicit = nil
	self._grid = nil
	self._grids = {} :: { Frame }
	-- все карточки по порядку: при смене числа колонок раскладываем заново
	self._placed = {} :: { { root: GuiObject, side: string? } }
	self.Columns = window:_columns()

	self:_buildPage()
	self.NavButton = window.Layout:CreateTabButton(self)
end

function Tab:_buildPage()
	local layout = self.Window.Layout
	local pad = layout.PagePadding
	local page = Create.New("ScrollingFrame", {
		Name = self.Title,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ScrollBarThickness = 3,
		ScrollBarImageTransparency = Tokens.Alpha.Scrollbar,
		VerticalScrollBarInset = Enum.ScrollBarInset.None,
		Visible = false,
		Parent = layout.Pages,
	}, {
		Create.Padding(pad[1], pad[2], pad[3], pad[4]),
		Create.List(Enum.FillDirection.Vertical, Tokens.Size.Gap),
	})
	self.Page = page
	self.Root = page

	if layout.ShowPageHeader then
		local header = Create.Frame({
			Name = "PageHeader",
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = 0,
			Parent = page,
		}, {
			Create.List(Enum.FillDirection.Vertical, 4),
			Create.Padding(0, 0, 4, 0),
		})
		self.HeaderTitle = Create.Text({
			Text = self.Title,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			TextSize = Tokens.Text.Page,
			FontFace = Tokens.Font(Tokens.Weight.Bold),
			LayoutOrder = 1,
			Parent = header,
		})
		self.HeaderDesc = Create.Text({
			Text = self.Desc or "",
			Visible = self.Desc ~= nil,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			TextWrapped = true,
			TextSize = Tokens.Text.Body,
			LayoutOrder = 2,
			Theme = { TextColor3 = "TextMuted" },
			Parent = header,
		})
	end

	-- пустая вкладка: иконка, название и подпись
	self.Empty = Create.New("Frame", {
		Name = "Empty",
		Size = UDim2.new(1, 0, 0, 220),
		BackgroundTransparency = 1,
		LayoutOrder = 1,
		Parent = page,
	}, {
		Create.Corner(Tokens.Radius.Card),
		Create.Stroke("Outline", 0.9),
		Create.List(Enum.FillDirection.Vertical, 8, {
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center,
		}),
		Icons.Image(self.Icon or "layers", 28, "TextMuted", { LayoutOrder = 1 }),
		Create.Text({
			Text = self.Title,
			AutomaticSize = Enum.AutomaticSize.XY,
			TextSize = Tokens.Text.Brand,
			FontFace = Tokens.Font(Tokens.Weight.Bold),
			LayoutOrder = 2,
		}),
		Create.Text({
			Text = "Nothing here yet.",
			AutomaticSize = Enum.AutomaticSize.XY,
			LayoutOrder = 3,
			Theme = { TextColor3 = "TextMuted" },
		}),
	})
end

-- Поставить карточку на страницу: в колонку сетки или на всю ширину.
function Tab:_place(root: GuiObject, side: string?)
	table.insert(self._placed, { root = root, side = side })
	self:_put(root, side)
end

-- Окно стало шире/уже: разложить карточки в новое число колонок, сохранив прокрутку.
function Tab:_relayout(columns: number)
	if columns == self.Columns then
		return
	end
	self.Columns = columns
	local scroll = self.Page.CanvasPosition
	for _, entry in self._placed do
		entry.root.Parent = nil
	end
	for _, grid in self._grids do
		grid:Destroy()
	end
	table.clear(self._grids)
	self._grid = nil
	self._blocks = 0
	for _, entry in self._placed do
		self:_put(entry.root, entry.side)
	end
	self.Page.CanvasPosition = scroll
end

function Tab:_put(root: GuiObject, side: string?)
	self.Empty.Visible = false
	self._blocks += 1
	if self.Columns < 2 or side == "Wide" then
		self._grid = nil
		root.LayoutOrder = self._blocks + 10
		root.Parent = self.Page
		return
	end
	local grid = self._grid
	if not grid then
		local frame = Create.Frame({
			Name = "Grid",
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = self._blocks + 10,
			Parent = self.Page,
		}, {
			Create.List(Enum.FillDirection.Horizontal, Tokens.Size.Gap),
		})
		local function column(order: number): Frame
			return Create.Frame({
				Name = if order == 1 then "Left" else "Right",
				Size = UDim2.new(0.5, -Tokens.Size.Gap / 2, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				LayoutOrder = order,
				Parent = frame,
			}, {
				Create.List(Enum.FillDirection.Vertical, Tokens.Size.Gap),
			})
		end
		grid = { frame = frame, left = column(1), right = column(2), counts = { 0, 0 } }
		self._grid = grid
		table.insert(self._grids, frame)
	end
	local useRight = if side == "Right" then true elseif side == "Left" then false else grid.counts[2] < grid.counts[1]
	local index = if useRight then 2 else 1
	grid.counts[index] += 1
	root.LayoutOrder = self._blocks
	root.Parent = if useRight then grid.right else grid.left
end

function Tab:Section(config: { [string]: any }?)
	local cfg = config or {}
	local section = Section.new(self, cfg)
	self:_place(section.Root, cfg.Side)
	table.insert(self.Sections, section)
	-- элементы после новой секции снова идут в новую неявную карточку
	self._implicit = nil
	return section
end

-- Элемент прямо во вкладке → в неявную карточку.
function Tab:_add(class: any, config: { [string]: any }?): any
	local section = self._implicit
	if not section or section.Destroyed then
		section = Section.new(self, { Implicit = true })
		self:_place(section.Root, nil)
		table.insert(self.Sections, section)
		self._implicit = section
	end
	return section:_add(class, config)
end

function Tab:_removeSection(section: any)
	local index = table.find(self.Sections, section)
	if index then
		table.remove(self.Sections, index)
	end
	for position, entry in self._placed do
		if entry.root == section.Root then
			table.remove(self._placed, position)
			break
		end
	end
	if self._implicit == section then
		self._implicit = nil
	end
	if not self.Destroyed then
		self.Empty.Visible = #self.Sections == 0
	end
end

function Tab:Select()
	self.Window:SelectTab(self)
end

-- Показать/скрыть страницу (вызывает окно).
function Tab:_setSelected(selected: boolean)
	self.Selected = selected
	self.Page.Visible = selected
	if self.NavButton then
		self.NavButton:SetActive(selected)
	end
end

function Tab:SetTitle(title: string)
	self.Title = title
	self.Page.Name = title
	if self.NavButton then
		self.NavButton:SetTitle(title)
	end
	if self.HeaderTitle then
		self.HeaderTitle.Text = title
	end
	self.Window:_tabChanged(self)
end

function Tab:SetDesc(desc: string?)
	self.Desc = desc
	if self.HeaderDesc then
		self.HeaderDesc.Text = desc or ""
		self.HeaderDesc.Visible = desc ~= nil and desc ~= ""
	end
end

function Tab:SetBadge(badge: string?)
	if self.NavButton and self.NavButton.SetBadge then
		self.NavButton:SetBadge(badge)
	end
end

function Tab:Lock()
	self.Locked = true
	if self.NavButton then
		self.NavButton:SetLocked(true)
	end
end

function Tab:Unlock()
	self.Locked = false
	if self.NavButton then
		self.NavButton:SetLocked(false)
	end
end

-- Прокрутить страницу так, чтобы элемент был виден.
function Tab:ScrollTo(element: any)
	local root = element.Root
	if not root then
		return
	end
	-- секция могла быть свёрнута
	if element.Container and element.Container.Open then
		element.Container:Open()
	end
	task.defer(function()
		local page = self.Page
		local scale = self.Window:GetScale()
		local offset = (root.AbsolutePosition.Y - page.AbsolutePosition.Y) / scale + page.CanvasPosition.Y
		page.CanvasPosition = Vector2.new(0, math.max(offset - 40, 0))
	end)
end

function Tab:Destroy()
	if self.Destroyed then
		return
	end
	for _, section in table.clone(self.Sections) do
		section:Destroy()
	end
	if self.NavButton then
		self.NavButton:Destroy()
	end
	self.Window:_removeTab(self)
	Container.Destroy(self)
end

return Tab

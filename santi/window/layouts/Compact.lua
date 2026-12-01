-- Вид «Compact» (вариант B): плавающее окно, вкладки-пилюли сверху, строка состояния снизу,
-- белый блик сверху и синее свечение снизу.
local Class = require("../../core/Class")
local Layout = require("./Layout")
local Create = require("../../core/Create")
local Icons = require("../../core/Icons")
local Services = require("../../core/Services")
local Theme = require("../../core/Theme")
local Tokens = require("../../core/Tokens")

local Compact = Class.extend(Layout, "Compact")
Compact.Name = "Compact"
Compact.Radius = Tokens.Radius.Window
Compact.DefaultSize = Vector2.new(760, 520)
Compact.MinSize = Vector2.new(480, 340) -- шапка с названием и кнопками + одна колонка карточек
Compact.PagePadding = { 14, 18, 18, 18 }

local HEADER = 50
local TABBAR = 44
local STATUS = Tokens.Size.StatusBar

-- Кнопка вкладки: пилюля с иконкой. Светлый фон активной — общий бегунок (Indicator),
-- он переезжает между вкладками; у самой кнопки — только лёгкая подсветка при наведении.
local TabButton = Class.extend(nil, "CompactTabButton")

function TabButton:init(layout: any, tab: any)
	self.Tab = tab
	self.Layout = layout
	local order = if tab.Group then tab.Group.Order + layout:_nextInGroup(tab.Group) else layout:_nextInGroup(nil)
	local button = Create.New("TextButton", {
		Name = tab.Title,
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.fromOffset(0, Tokens.Size.Tab),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		LayoutOrder = order,
		Theme = { BackgroundColor3 = "TabActive" },
		Parent = layout.TabList,
	}, {
		Create.Corner(Tokens.Radius.Pill),
		Create.Padding(0, 14, 0, if tab.Icon then 12 else 14),
		Create.List(Enum.FillDirection.Horizontal, 6, { VerticalAlignment = Enum.VerticalAlignment.Center }),
	})
	if tab.Icon then
		self.Icon = Icons.Image(tab.Icon, 14, "Icon", { LayoutOrder = 1, Parent = button })
	end
	self.Label = Create.Text({
		Text = tab.Title,
		Size = UDim2.fromScale(0, 1),
		AutomaticSize = Enum.AutomaticSize.X,
		FontFace = Tokens.Font(Tokens.Weight.Medium),
		LayoutOrder = 2,
		Theme = { TextColor3 = "Icon" },
		Parent = button,
	})
	self.LockIcon = Icons.Image("lock", 12, "TextDisabled", { LayoutOrder = 3, Visible = tab.Locked, Parent = button })
	self.Button = button
	self.Connection = button.Activated:Connect(function()
		tab:Select()
	end)
	self.HoverIn = button.MouseEnter:Connect(function()
		if not tab.Selected then
			Theme.Rebind(self.Label, "TextColor3", "Text", Tokens.Motion.Hover)
			Create.Tween(button, { BackgroundTransparency = 0.94 }, Tokens.Motion.Hover)
		end
	end)
	self.HoverOut = button.MouseLeave:Connect(function()
		if not tab.Selected then
			Theme.Rebind(self.Label, "TextColor3", "Icon", Tokens.Motion.Hover)
		end
		Create.Tween(button, { BackgroundTransparency = 1 }, Tokens.Motion.Hover)
	end)
end

function TabButton:SetActive(active: boolean)
	local info = Tokens.Motion.Switch
	Create.Tween(self.Button, { BackgroundTransparency = 1 }, info)
	Theme.Rebind(self.Label, "TextColor3", if active then "TabActiveText" else "Icon", info)
	if self.Icon then
		Theme.Rebind(self.Icon, "ImageColor3", if active then "TabActiveText" else "Icon", info)
	end
	if active then
		self.Layout:_moveIndicator(self.Button, true)
	end
end

function TabButton:SetTitle(title: string)
	self.Label.Text = title
end

function TabButton:SetLocked(locked: boolean)
	self.LockIcon.Visible = locked
end

function TabButton:Destroy()
	self.Connection:Disconnect()
	self.HoverIn:Disconnect()
	self.HoverOut:Disconnect()
	self.Button:Destroy()
end

function Compact:_nextInGroup(group: any?): number
	self._counters = self._counters or {}
	local key = if group then group.Order else 0
	self._counters[key] = (self._counters[key] or 0) + 1
	return self._counters[key]
end

function Compact:Build(root: Frame)
	local window = self.Window
	local config = window.Config

	-- эффекты — векторные градиенты со скруглением окна: чёткие на любом экране
	local effects = window.Effects
	-- белый блик сверху
	Create.New("Frame", {
		Name = "Shine",
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 180),
		Theme = { BackgroundColor3 = "Outline" },
		Parent = effects,
	}, {
		window:Corner(),
		Create.Gradient({ Rotation = 90, Transparency = NumberSequence.new(Tokens.Alpha.Shine, 1) }),
	})
	-- синее свечение снизу на всю ширину
	local glow = Create.GradientGlow({
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, 260),
		Parent = effects,
	}, 0.8, true)
	window:Corner().Parent = glow

	-- шапка
	local header = Create.Frame({
		Name = "Header",
		Size = UDim2.new(1, 0, 0, HEADER),
		ZIndex = 2,
		Parent = root,
	}, {
		Create.Padding(14, 14, 4, 18),
		Create.List(Enum.FillDirection.Horizontal, 10, { VerticalAlignment = Enum.VerticalAlignment.Center }),
	})
	self.DragHandle = header
	self:Logo(22, { LayoutOrder = 1, Parent = header })
	self.TitleLabel = Create.Text({
		Text = config.Title or "SantiHub",
		Size = UDim2.fromScale(0, 1),
		AutomaticSize = Enum.AutomaticSize.X,
		TextSize = Tokens.Text.Brand,
		FontFace = Tokens.Font(Tokens.Weight.Bold),
		LayoutOrder = 2,
		Parent = header,
	})
	-- плашка «игра · режим» с зелёной точкой
	local author = Create.New("Frame", {
		Name = "Author",
		Size = UDim2.fromOffset(0, 24),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = Tokens.Alpha.Field,
		LayoutOrder = 3,
		Visible = config.Author ~= nil and config.Author ~= "",
		Theme = { BackgroundColor3 = "Outline" },
		Parent = header,
	}, {
		Create.Corner(Tokens.Radius.Pill),
		Create.Stroke("Outline", 0.92),
		Create.Padding(0, 10, 0, 10),
		Create.List(Enum.FillDirection.Horizontal, 6, { VerticalAlignment = Enum.VerticalAlignment.Center }),
	})
	self:Dot(6, "Success", 1, author)
	self.AuthorLabel = Create.Text({
		Text = config.Author or "",
		Size = UDim2.fromScale(0, 1),
		AutomaticSize = Enum.AutomaticSize.X,
		TextSize = Tokens.Text.Small,
		LayoutOrder = 2,
		Theme = { TextColor3 = "TextSoft" },
		Parent = author,
	})
	self.AuthorPill = author
	Create.Frame({ Name = "Spacer", LayoutOrder = 4, Parent = header }, {
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
	})
	if config.Search ~= false then
		self:HeaderButton("search", nil, { LayoutOrder = 5, Parent = header }, function()
			window:OpenSearch()
		end)
	end
	self:HeaderButton("minus", nil, { LayoutOrder = 6, Parent = header }, function()
		window:Close()
	end)
	self:MaximizeButton(nil, { LayoutOrder = 7, Parent = header })
	self:HeaderButton("x", nil, { LayoutOrder = 8, Parent = header }, function()
		window:RequestClose()
	end)

	-- панель вкладок-пилюль (прокрутка по горизонтали, если не помещаются).
	-- Слои снизу вверх: Track (фон панели) → Indicator (бегунок) → Pills (кнопки).
	-- Бегунок не может лежать в Pills: там UIListLayout, он бы встал в ряд с кнопками.
	local bar = Create.New("ScrollingFrame", {
		Name = "TabBar",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.fromOffset(18, HEADER + 4),
		Size = UDim2.new(1, -36, 0, TABBAR - 6),
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.X,
		ScrollingDirection = Enum.ScrollingDirection.X,
		ScrollBarThickness = 0,
		ZIndex = 2,
		Parent = root,
	})
	local height = Tokens.Size.Tab + 8
	local track = Create.New("Frame", {
		Name = "Track",
		Size = UDim2.fromOffset(0, height),
		BackgroundTransparency = Tokens.Alpha.Field,
		ZIndex = 1,
		Theme = { BackgroundColor3 = "Outline" },
		Parent = bar,
	}, {
		Create.Corner(Tokens.Radius.Pill),
		Create.Stroke("Outline", 0.92),
	})
	self.Indicator = Create.New("Frame", {
		Name = "Indicator",
		Size = UDim2.fromOffset(0, Tokens.Size.Tab),
		Position = UDim2.fromOffset(3, 4),
		Visible = false,
		ZIndex = 2,
		Theme = { BackgroundColor3 = "TabActive" },
		Parent = bar,
	}, {
		Create.Corner(Tokens.Radius.Pill),
	})
	local pills = Create.Frame({
		Name = "Pills",
		Size = UDim2.fromOffset(0, height),
		AutomaticSize = Enum.AutomaticSize.X,
		ZIndex = 3,
		Parent = bar,
	}, {
		Create.Padding(3),
		Create.List(Enum.FillDirection.Horizontal, 2, { VerticalAlignment = Enum.VerticalAlignment.Center }),
	})
	self.TabList = pills
	-- фон повторяет ширину ряда кнопок; бегунок — положение активной
	self:Give(pills:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		local ratio = pills.AbsoluteSize.Y / height
		if ratio > 0 then
			track.Size = UDim2.fromOffset(math.floor(pills.AbsoluteSize.X / ratio + 0.5), height)
		end
		self:_moveIndicator(self.ActiveButton, false)
	end))

	-- страницы
	local hasStatus = config.StatusBar ~= false
	local top = HEADER + TABBAR
	self.Pages = Create.Frame({
		Name = "Pages",
		Position = UDim2.fromOffset(0, top),
		Size = UDim2.new(1, 0, 1, -(top + (if hasStatus then STATUS else 0))),
		ZIndex = 1,
		Parent = root,
	})

	if hasStatus then
		self:_buildStatus(root)
	end
end

function Compact:_buildStatus(root: Frame)
	local window = self.Window
	local status = Create.Frame({
		Name = "StatusBar",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, STATUS),
		ZIndex = 2,
		Parent = root,
	})
	Create.New("Frame", {
		Name = "Line",
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundTransparency = Tokens.Alpha.Divider,
		Theme = { BackgroundColor3 = "Outline" },
		Parent = status,
	})
	local row = Create.Frame({
		Name = "Row",
		Size = UDim2.fromScale(1, 1),
		Parent = status,
	}, {
		Create.Padding(0, 18, 0, 18),
		Create.List(Enum.FillDirection.Horizontal, 10, { VerticalAlignment = Enum.VerticalAlignment.Center }),
	})
	self.StatusDot = self:Dot(6, "Success", 1, row)
	self.StatusLabel = Create.Text({
		Text = window.Config.Status or "Connected",
		Size = UDim2.fromScale(0, 1),
		AutomaticSize = Enum.AutomaticSize.X,
		TextSize = Tokens.Text.Small,
		LayoutOrder = 2,
		Theme = { TextColor3 = "TextSoft" },
		Parent = row,
	})
	local executor = Services.ExecutorName()
	if executor then
		Create.Text({
			Text = executor,
			Size = UDim2.fromScale(0, 1),
			AutomaticSize = Enum.AutomaticSize.X,
			TextSize = Tokens.Text.Small,
			LayoutOrder = 3,
			Theme = { TextColor3 = "TextMuted" },
			Parent = row,
		})
	end
	if window.Config.Version then
		Create.Text({
			Text = window.Config.Version,
			Size = UDim2.fromScale(0, 1),
			AutomaticSize = Enum.AutomaticSize.X,
			TextSize = Tokens.Text.Small,
			LayoutOrder = 4,
			Theme = { TextColor3 = "TextMuted" },
			Parent = row,
		})
	end
	Create.Frame({ Name = "Spacer", LayoutOrder = 5, Parent = row }, {
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
	})
	-- на телефоне клавиши нет — подсказку не показываем
	if not Services.IsTouch() then
		self:KeyHint(row, 6)
	end
end

function Compact:CreateTabButton(tab: any): any
	return TabButton.new(self, tab)
end

-- Перевести бегунок под кнопку активной вкладки. Координаты считаем от ряда кнопок и делим
-- на его текущий масштаб (во время анимации окна он не равен window.Scale).
function Compact:_moveIndicator(button: GuiObject?, animate: boolean)
	self.ActiveButton = button
	local indicator = self.Indicator
	if not button or not button.Parent then
		indicator.Visible = false
		return
	end
	local pills = self.TabList
	local ratio = pills.AbsoluteSize.Y / (Tokens.Size.Tab + 8)
	if ratio <= 0 or button.AbsoluteSize.X <= 0 then
		-- ещё не разложено: поставим, когда поменяется размер ряда
		return
	end
	local offset = (button.AbsolutePosition - pills.AbsolutePosition) / ratio
	local width = button.AbsoluteSize.X / ratio
	local goal = {
		Position = UDim2.fromOffset(math.floor(offset.X + 0.5), math.floor(offset.Y + 0.5)),
		Size = UDim2.fromOffset(math.floor(width + 0.5), Tokens.Size.Tab),
	}
	if animate and indicator.Visible then
		Create.Tween(indicator, goal, Tokens.Motion.Slide)
	else
		indicator.Position = goal.Position
		indicator.Size = goal.Size
		indicator.Visible = true
	end
end

-- Группа вкладок: тонкая вертикальная черта между группами пилюль.
function Compact:AddGroup(title: string): { Order: number }
	local group = Layout.AddGroup(self, title)
	if self.Groups > 1 or (self._counters and self._counters[0]) then
		Create.New("Frame", {
			Name = "GroupDivider",
			BorderSizePixel = 0,
			Size = UDim2.fromOffset(1, 16),
			BackgroundTransparency = 0.88,
			LayoutOrder = group.Order,
			Theme = { BackgroundColor3 = "Outline" },
			Parent = self.TabList,
		})
	end
	return group
end

function Compact:SetStatus(text: string, token: string?)
	if self.StatusLabel then
		self.StatusLabel.Text = text
		Theme.Rebind(self.StatusDot, "BackgroundColor3", token or "Success", Tokens.Motion.Hover)
	end
end

function Compact:SetTitle(title: string)
	self.TitleLabel.Text = title
end

function Compact:SetAuthor(author: string?)
	self.AuthorLabel.Text = author or ""
	self.AuthorPill.Visible = author ~= nil and author ~= ""
end

return Compact

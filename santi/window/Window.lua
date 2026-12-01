-- Окно: ScreenGui, рамка с тенью, вид (Layout), вкладки, слой оверлеев, масштаб,
-- открытие/скрытие по клавише, перетаскивание, изменение размера, разворот на весь экран,
-- поиск, диалоги.
--
-- Config: Title, Author, Icon, Version, Layout ("Compact" | "Sidebar"), Size (UDim2),
--         ToggleKey, Columns, AutoScale (true), Scale, Search (true), StatusBar (true), Status,
--         User { Name, Initials, Avatar, Status, StatusColor, Detail }, Mascot, MascotTransparency,
--         OpenButton { Enabled, Title, Icon }, ConfirmClose (true),
--         Resizable (true) — тянуть за правый/нижний край и угол, MinSize (Vector2),
--         Maximizable (true) — кнопка и двойной клик по шапке, Maximized (false) — открыть развёрнутым.
local Class = require("../core/Class")
local Component = require("../core/Component")
local Create = require("../core/Create")
local Draggable = require("../core/Draggable")
local Services = require("../core/Services")
local Signal = require("../core/Signal")
local Tokens = require("../core/Tokens")
local Tab = require("./Tab")
local Compact = require("./layouts/Compact")
local Sidebar = require("./layouts/Sidebar")
local OpenButton = require("./OpenButton")
local Dialog = require("../overlays/Dialog")
local Search = require("../overlays/Search")
local Tooltip = require("../overlays/Tooltip")

local UserInputService = Services.UserInputService

local SHADOW_ALPHA = 0.35
local DOUBLE_CLICK = 0.32

local Window = Class.extend(Component, "Window")

Window.Layouts = {
	Compact = Compact,
	Sidebar = Sidebar,
}

function Window:init(library: any, config: { [string]: any })
	Component.init(self)
	self.Library = library
	self.Config = config
	self.Title = config.Title or "SantiHub"
	self.Tabs = {} :: { any }
	self.SelectedTab = nil
	self.Closed = false
	self.Index = {} :: { any } -- элементы для поиска
	self.ToggleKey = config.ToggleKey or Enum.KeyCode.RightShift
	self.Scale = 1
	self.Maximized = false
	self.Resizing = false
	self.Corners = {} :: { UICorner } -- скругления окна: при развороте уходят в 0

	self.Opened = Signal.new()
	self.Hidden = Signal.new()
	self.TabSelected = Signal.new()
	self.Resized = Signal.new() -- (size: Vector2) — размер окна без масштаба
	self.MaximizeChanged = Signal.new() -- (maximized: boolean)

	local layoutClass = Window.Layouts[config.Layout or "Compact"] or Compact
	self.LayoutClass = layoutClass
	self.Radius = layoutClass.Radius
	local size = config.Size or UDim2.fromOffset(layoutClass.DefaultSize.X, layoutClass.DefaultSize.Y)
	self.BaseSize = Vector2.new(size.X.Offset, size.Y.Offset)
	-- по этому размеру AutoScale подгоняет масштаб; ручной ресайз и разворот его не меняют
	self.DesignSize = self.BaseSize
	self.MinSize = config.MinSize or layoutClass.MinSize or Vector2.new(460, 320)

	self:_buildFrame(layoutClass)
	self.Layout = layoutClass.new(self)
	self:Give(self.Layout)
	self._lastColumns = self:_columns()

	-- поверх вида: слой диалогов окна (затемнение в границах окна)
	self.DialogLayer = Create.Frame({
		Name = "Dialogs",
		Size = UDim2.fromScale(1, 1),
		ZIndex = 50,
		Parent = self.Root,
	})

	self.Drag = Draggable.new(self.Layout.DragHandle or self.Root, self.Holder)
	self:Give(self.Drag)
	self:_bindDoubleClick()

	self.Tooltip = Tooltip.new(self)
	self:Give(self.Tooltip)
	self.OpenButton = OpenButton.new(self, config.OpenButton or {})
	self:Give(self.OpenButton)

	if config.Resizable ~= false then
		self:_buildResize()
	end
	self:_bindToggleKey()
	self:_bindScale()
	if config.Maximized and config.Maximizable ~= false then
		self:SetMaximized(true, true)
	end
	self:_animateOpen()
end

-- Скругление в радиус окна; при развороте на весь экран оно плавно уходит в 0.
-- Виды берут его для всего, что повторяет контур окна (фон, блик, свечение, сайдбар).
function Window:Corner(): UICorner
	local corner = Create.Corner(if self.Maximized then 0 else self.Radius)
	table.insert(self.Corners, corner)
	return corner
end

function Window:_buildFrame(layoutClass: any)
	local gui = Create.New("ScreenGui", {
		Name = tostring(math.random(1e8, 1e9)),
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 999,
	})
	gui.Parent = Services.GuiParent()
	self.Gui = gui
	self:Give(gui)

	local holder = Create.Frame({
		Name = "Window",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(self.BaseSize.X, self.BaseSize.Y),
		Parent = gui,
	})
	self.Holder = holder
	self.Scaler = Create.New("UIScale", { Parent = holder })
	self.Shadow = Create.Shadow(46, SHADOW_ALPHA, 0)
	self.Shadow.Parent = holder

	-- CanvasGroup только на время появления/скрытия: в нём окно плавно проявляется целиком.
	-- Постоянно держать окно в CanvasGroup нельзя — он рисует в текстуру с пониженным
	-- разрешением, и текст с иконками «мылятся» и пикселят.
	self.Fader = Create.New("CanvasGroup", {
		Name = "Fader",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 1,
		Parent = holder,
	})

	local root = Create.New("Frame", {
		Name = "Root",
		Size = UDim2.fromScale(1, 1),
		ClipsDescendants = true,
		ZIndex = 1,
		Theme = { BackgroundColor3 = "Window" },
		Parent = holder,
	}, {
		self:Corner(),
		Create.Stroke("Outline", Tokens.Alpha.Outline),
	})
	self.Root = root

	-- эффекты (блик, свечение) — векторные градиенты со скруглением окна (window:Corner()),
	-- поэтому повторяют контур без CanvasGroup и остаются чёткими на любом экране
	self.Effects = Create.Frame({
		Name = "Effects",
		Size = UDim2.fromScale(1, 1),
		ZIndex = 0,
		Parent = root,
	})

	-- слой оверлеев (меню, тултипы, выбор цвета) поверх всего экрана, с тем же масштабом
	local overlay = Create.Frame({
		Name = "Overlay",
		Size = UDim2.fromScale(1, 1),
		ZIndex = 100,
		Parent = gui,
	})
	self.OverlayScaler = Create.New("UIScale", { Parent = overlay })
	self.Overlay = overlay
end

-- Масштаб: AutoScale ужимает окно под экран (телефоны), Scale — ручной множитель.
function Window:_bindScale()
	local camera = workspace.CurrentCamera
	local function update()
		local base = self.Config.Scale or 1
		local scale = base
		if self.Config.AutoScale ~= false and camera then
			local viewport = camera.ViewportSize
			local design = self.DesignSize
			local fit = math.min(viewport.X * 0.94 / design.X, viewport.Y * 0.9 / design.Y)
			scale = math.min(base, fit)
		end
		scale = math.max(scale, 0.3)
		self.Scale = scale
		if not self._animating then
			self.Scaler.Scale = scale
		end
		self.OverlayScaler.Scale = scale
		self.Overlay.Size = UDim2.fromScale(1 / scale, 1 / scale)
		-- развёрнутое окно следует за размером экрана
		if self.Maximized then
			self:_applyMaximized(false)
		end
	end
	update()
	if camera then
		self:Give(camera:GetPropertyChangedSignal("ViewportSize"):Connect(update))
	end
end

function Window:GetScale(): number
	return self.Scale
end

-- Сколько колонок карточек помещается на странице.
function Window:_columns(): number
	if self.Config.Columns then
		return self.Config.Columns
	end
	local pad = self.LayoutClass.PagePadding
	local width = self.BaseSize.X - self.LayoutClass.NavWidth - pad[2] - pad[4]
	return if width >= 520 then 2 else 1
end

-- Размер окна поменялся: перестроить колонки, если их число стало другим.
function Window:_reflow()
	local columns = self:_columns()
	if columns == self._lastColumns then
		return
	end
	self._lastColumns = columns
	for _, tab in self.Tabs do
		tab:_relayout(columns)
	end
end

-- Экран в координатах окна (без масштаба).
function Window:_screenSize(): Vector2
	local size = self.Gui.AbsoluteSize
	if size.X < 1 then
		local camera = workspace.CurrentCamera
		size = if camera then camera.ViewportSize else Vector2.new(1280, 720)
	end
	return size / self.Scale
end

function Window:_setBaseSize(size: Vector2)
	self.BaseSize = size
	self:_reflow()
	self.Resized:Fire(size)
end

-- Изменение размера ---------------------------------------------------------------
-- Зоны захвата лежат в Holder (не в Root, который обрезает): правый край, нижний край и угол.
-- Верхний левый угол окна при этом остаётся на месте.

local HINT_IDLE = 0.8
local ARC_IDLE = 0.35

function Window:_buildResize()
	local edge = Tokens.Size.ResizeEdge
	local cornerSize = Tokens.Size.ResizeCorner
	local grips = {}
	self.Grips = grips

	local function hint(grip: Frame, props: { [string]: any })
		-- акцентная черта на краю: в покое еле видна, ярче при наведении и пока тянем
		local line = Create.New("Frame", {
			Name = "Hint",
			BorderSizePixel = 0,
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = HINT_IDLE,
			ZIndex = 21,
			Theme = { BackgroundColor3 = "Accent2" },
			Parent = grip,
		}, {
			Create.Corner(Tokens.Radius.Pill),
		})
		for key, value in props do
			(line :: any)[key] = value
		end
		return line
	end

	local function grip(name: string, axis: Vector2, props: { [string]: any })
		local frame = Create.Frame({ Name = name, Active = true, ZIndex = 20, Parent = self.Holder })
		for key, value in props do
			(frame :: any)[key] = value
		end
		local entry = { Frame = frame, Axis = axis, Lines = {} :: { GuiObject } }
		table.insert(grips, entry)
		return entry
	end

	-- зоны краёв лежат поровну внутри и снаружи окна, черта идёт ровно по краю
	local half = edge / 2
	-- правый край: от шапки до угла
	local right = grip("ResizeRight", Vector2.new(1, 0), {
		Position = UDim2.new(1, -half, 0, cornerSize),
		Size = UDim2.new(0, edge, 1, -cornerSize * 2),
	})
	table.insert(right.Lines, hint(right.Frame, { Position = UDim2.new(0, half, 0.5, 0), Size = UDim2.new(0, 3, 0.3, 0) }))
	-- нижний край
	local bottom = grip("ResizeBottom", Vector2.new(0, 1), {
		Position = UDim2.new(0, cornerSize, 1, -half),
		Size = UDim2.new(1, -cornerSize * 2, 0, edge),
	})
	table.insert(bottom.Lines, hint(bottom.Frame, { Position = UDim2.new(0.5, 0, 0, half), Size = UDim2.new(0.3, 0, 0, 3) }))
	-- угол: дуга снаружи скругления, всегда видна (как у WindUI, тот же ассет)
	local corner = grip("ResizeCorner", Vector2.new(1, 1), {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(1, 1),
		Size = UDim2.fromOffset(cornerSize * 2, cornerSize * 2),
		ZIndex = 22,
	})
	local arc = Create.New("ImageLabel", {
		Name = "Arc",
		BackgroundTransparency = 1,
		Image = "rbxassetid://120997033468887",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, -16, 0.5, -16),
		Size = UDim2.fromOffset(96, 96),
		ImageTransparency = ARC_IDLE,
		ZIndex = 23,
		Theme = { ImageColor3 = "TextMuted" },
		Parent = corner.Frame,
	})
	table.insert(corner.Lines, arc)

	local active: InputObject? = nil
	local current: any = nil
	local startPointer = Vector2.zero
	local startSize = self.BaseSize
	local startPosition = self.Holder.Position

	local function show(entry: any, on: boolean)
		for _, line in entry.Lines do
			local goal = if line.Name == "Arc"
				then { ImageTransparency = if on then 0 else ARC_IDLE }
				else { BackgroundTransparency = if on then 0.35 else HINT_IDLE }
			Create.Tween(line, goal, Tokens.Motion.Hover)
		end
	end

	for _, entry in grips do
		local frame = entry.Frame
		self:Give(frame.MouseEnter:Connect(function()
			if not active then
				show(entry, true)
			end
		end))
		self:Give(frame.MouseLeave:Connect(function()
			if current ~= entry then
				show(entry, false)
			end
		end))
		self:Give(frame.InputBegan:Connect(function(input: InputObject)
			local kind = input.UserInputType
			if active or self.Maximized or self.Closed then
				return
			end
			if kind ~= Enum.UserInputType.MouseButton1 and kind ~= Enum.UserInputType.Touch then
				return
			end
			active = input
			current = entry
			self.Resizing = true
			startPointer = Vector2.new(input.Position.X, input.Position.Y)
			startSize = self.BaseSize
			startPosition = self.Holder.Position
			show(entry, true)
		end))
	end

	self:Give(UserInputService.InputChanged:Connect(function(input: InputObject)
		if not active then
			return
		end
		local kind = input.UserInputType
		local matches = (kind == Enum.UserInputType.MouseMovement and active.UserInputType == Enum.UserInputType.MouseButton1)
			or input == active
		if not matches then
			return
		end
		local scale = self.Scale
		local delta = (Vector2.new(input.Position.X, input.Position.Y) - startPointer) / scale
		local axis = current.Axis
		local screen = self:_screenSize()
		local min = self.MinSize
		local width = if axis.X ~= 0 then math.clamp(startSize.X + delta.X, min.X, math.max(screen.X, min.X)) else startSize.X
		local height = if axis.Y ~= 0 then math.clamp(startSize.Y + delta.Y, min.Y, math.max(screen.Y, min.Y)) else startSize.Y
		local size = Vector2.new(math.floor(width + 0.5), math.floor(height + 0.5))
		if size == self.BaseSize then
			return
		end
		-- окно привязано центром: сдвигаем центр на половину прироста — левый верх стоит
		local grow = (size - startSize) * scale / 2
		self.Holder.Size = UDim2.fromOffset(size.X, size.Y)
		self.Holder.Position = UDim2.new(
			startPosition.X.Scale,
			startPosition.X.Offset + grow.X,
			startPosition.Y.Scale,
			startPosition.Y.Offset + grow.Y
		)
		self:_setBaseSize(size)
	end))

	self:Give(UserInputService.InputEnded:Connect(function(input: InputObject)
		if not active then
			return
		end
		if input == active or input.UserInputType == active.UserInputType then
			active = nil
			self.Resizing = false
			local entry = current
			current = nil
			if entry then
				show(entry, false)
			end
		end
	end))
end

function Window:_setResizeEnabled(enabled: boolean)
	for _, entry in self.Grips or {} do
		entry.Frame.Visible = enabled
	end
end

-- Разворот на весь экран -------------------------------------------------------------

function Window:SetMaximized(maximized: boolean, instant: boolean?)
	if self.Destroyed or maximized == self.Maximized then
		return
	end
	if maximized and self.Config.Maximizable == false then
		return
	end
	if maximized then
		self._restore = { Size = self.BaseSize, Position = self.Holder.Position }
	end
	self.Maximized = maximized
	self.Drag.Enabled = not maximized
	self:_setResizeEnabled(not maximized)
	self:_applyMaximized(not instant)
	self.Layout:SetMaximized(maximized)
	self.MaximizeChanged:Fire(maximized)
end

function Window:ToggleMaximize()
	self:SetMaximized(not self.Maximized)
end

-- Подогнать рамку под состояние: развёрнуто — на весь экран без скруглений и тени.
function Window:_applyMaximized(animate: boolean)
	local info = if animate then Tokens.Motion.Maximize else TweenInfo.new(0)
	local size: Vector2, position: UDim2, radius: number
	if self.Maximized then
		local screen = self:_screenSize()
		size = Vector2.new(math.floor(screen.X), math.floor(screen.Y))
		position = UDim2.fromScale(0.5, 0.5)
		radius = 0
	else
		local restore = self._restore
		size = if restore then restore.Size else self.BaseSize
		position = if restore then restore.Position else self.Holder.Position
		radius = self.Radius
	end
	if animate then
		Create.Tween(self.Holder, { Size = UDim2.fromOffset(size.X, size.Y), Position = position }, info)
	else
		self.Holder.Size = UDim2.fromOffset(size.X, size.Y)
		self.Holder.Position = position
	end
	for _, corner in self.Corners do
		if corner.Parent then
			if animate then
				Create.Tween(corner, { CornerRadius = UDim.new(0, radius) }, info)
			else
				corner.CornerRadius = UDim.new(0, radius)
			end
		end
	end
	if not self.Closed and not self._animating then
		Create.Tween(self.Shadow, { ImageTransparency = self:_shadowAlpha() }, info)
	end
	self:_setBaseSize(size)
end

function Window:_shadowAlpha(): number
	return if self.Maximized then 1 else SHADOW_ALPHA
end

-- Двойной клик по шапке — развернуть/вернуть. Клики по кнопкам шапки не считаются.
function Window:_bindDoubleClick()
	local handle = self.Layout.DragHandle
	if not handle then
		return
	end
	local last = 0
	self:Give(handle.InputBegan:Connect(function(input: InputObject)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 then
			return
		end
		local now = os.clock()
		if now - (self._buttonAt or 0) < DOUBLE_CLICK then
			last = 0
			return
		end
		if now - last < DOUBLE_CLICK then
			last = 0
			self:ToggleMaximize()
		else
			last = now
		end
	end))
end

-- Кнопка шапки нажата (вид вызывает это из своих кнопок), чтобы не принять клик за двойной.
function Window:_markButton()
	self._buttonAt = os.clock()
end

function Window:_bindToggleKey()
	self:Give(UserInputService.InputBegan:Connect(function(input: InputObject)
		if input.KeyCode ~= self.ToggleKey or input.KeyCode == Enum.KeyCode.Unknown then
			return
		end
		if UserInputService:GetFocusedTextBox() then
			return
		end
		self:Toggle()
	end))
end

function Window:SetToggleKey(key: Enum.KeyCode)
	self.ToggleKey = key
	self.Layout:SetToggleKeyName(key.Name)
end

function Window:GetToggleKeyName(): string
	return self.ToggleKey.Name
end

-- Открытие/скрытие: окно проявляется, всплывает на 14 px и масштабируется с лёгким отскоком.
-- На время анимации Root лежит в CanvasGroup (Fader) — только так оно гаснет целиком.
function Window:_beginFade(): number
	self._animId = (self._animId or 0) + 1
	self._animating = true
	self.Root.Parent = self.Fader
	return self._animId
end

function Window:_endFade(id: number): boolean
	if self._animId ~= id or self.Destroyed then
		return false
	end
	self._animating = false
	self.Scaler.Scale = self.Scale
	self.Root.Parent = self.Holder
	self.Fader.GroupTransparency = 0
	self.Fader.Position = UDim2.new()
	return true
end

function Window:_animateOpen()
	local id = self:_beginFade()
	self.Holder.Visible = true
	self.Fader.GroupTransparency = 1
	self.Fader.Position = UDim2.fromOffset(0, 14)
	self.Scaler.Scale = self.Scale * 0.94
	self.Shadow.ImageTransparency = 1
	Create.Tween(self.Fader, { GroupTransparency = 0 }, Tokens.Motion.WindowFade)
	Create.Tween(self.Fader, { Position = UDim2.new() }, Tokens.Motion.Open)
	Create.Tween(self.Shadow, { ImageTransparency = self:_shadowAlpha() }, Tokens.Motion.Open)
	local tween = Create.Tween(self.Scaler, { Scale = self.Scale }, Tokens.Motion.WindowIn)
	tween.Completed:Once(function()
		self:_endFade(id)
	end)
end

function Window:Open()
	if self.Destroyed or not self.Closed then
		return
	end
	self.Closed = false
	self:_animateOpen()
	self.OpenButton:Update()
	self.Opened:Fire()
end

function Window:Close()
	if self.Destroyed or self.Closed then
		return
	end
	self.Closed = true
	local id = self:_beginFade()
	local out = Tokens.Motion.WindowOut
	Create.Tween(self.Fader, { GroupTransparency = 1 }, out)
	Create.Tween(self.Fader, { Position = UDim2.fromOffset(0, 10) }, out)
	Create.Tween(self.Shadow, { ImageTransparency = 1 }, out)
	local tween = Create.Tween(self.Scaler, { Scale = self.Scale * 0.95 }, out)
	tween.Completed:Once(function()
		if self._animId == id and self.Closed and not self.Destroyed then
			self.Holder.Visible = false
		end
		self:_endFade(id)
	end)
	self.Tooltip:Hide()
	self.OpenButton:Update()
	self.Hidden:Fire()
end

function Window:Toggle()
	if self.Closed then
		self:Open()
	else
		self:Close()
	end
end

-- WindUI-совместимые подписки.
function Window:OnOpen(callback: () -> ())
	return self.Opened:Connect(callback)
end

function Window:OnClose(callback: () -> ())
	return self.Hidden:Connect(callback)
end

function Window:OnDestroy(callback: () -> ())
	return self.Destroying:Connect(callback)
end

-- Вкладки ------------------------------------------------------------------

function Window:Tab(config: { [string]: any }?)
	local tab = Tab.new(self, config or {})
	table.insert(self.Tabs, tab)
	if not self.SelectedTab and not tab.Locked then
		self:SelectTab(tab)
	end
	return tab
end

-- Группа вкладок: Window:Section{ Title }:Tab{...}.
function Window:Section(config: { [string]: any }?)
	local cfg = config or {}
	local group = self.Layout:AddGroup(cfg.Title or "")
	local window = self
	return {
		Title = cfg.Title,
		Group = group,
		Tab = function(_, tabConfig: { [string]: any }?)
			local tc = tabConfig or {}
			tc.Group = group
			return window:Tab(tc)
		end,
	}
end

function Window:Divider()
	self.Layout:AddGroup("")
end

function Window:SelectTab(target: any)
	local tab = if typeof(target) == "number" then self.Tabs[target] else target
	if not tab or tab.Locked or tab == self.SelectedTab then
		return
	end
	local previous = self.SelectedTab
	if previous and not previous.Destroyed then
		previous:_setSelected(false)
	end
	self.SelectedTab = tab
	tab:_setSelected(true)
	self.Layout:OnTabSelected(tab)
	-- контент въезжает со стороны выбранной вкладки: правее — справа, левее — слева
	local direction = 0
	if previous then
		local from, to = table.find(self.Tabs, previous), table.find(self.Tabs, tab)
		if from and to then
			direction = if to > from then 1 else -1
		end
	end
	tab.Page.Position = if direction == 0 then UDim2.fromOffset(0, 8) else UDim2.fromOffset(22 * direction, 0)
	Create.Tween(tab.Page, { Position = UDim2.new() }, Tokens.Motion.Slide)
	self.TabSelected:Fire(tab)
end

function Window:_tabChanged(tab: any)
	if tab == self.SelectedTab then
		self.Layout:OnTabSelected(tab)
	end
end

function Window:_removeTab(tab: any)
	local index = table.find(self.Tabs, tab)
	if index then
		table.remove(self.Tabs, index)
	end
	if self.SelectedTab == tab then
		self.SelectedTab = nil
		for _, other in self.Tabs do
			if not other.Locked then
				self:SelectTab(other)
				break
			end
		end
	end
end

-- Поиск ---------------------------------------------------------------------

function Window:_indexElement(element: any)
	table.insert(self.Index, element)
end

function Window:_unindexElement(element: any)
	local index = table.find(self.Index, element)
	if index then
		table.remove(self.Index, index)
	end
end

function Window:OpenSearch()
	if self.Search and not self.Search.Destroyed then
		return
	end
	self.Search = Search.new(self)
end

-- Перейти к элементу: открыть вкладку, прокрутить, подсветить.
function Window:Reveal(element: any)
	local tab = element.Tab
	if tab then
		self:SelectTab(tab)
		tab:ScrollTo(element)
	end
	task.delay(0.15, function()
		if not element.Destroyed then
			element:Highlight()
		end
	end)
end

-- Диалоги и данные ---------------------------------------------------------

function Window:Dialog(config: { [string]: any })
	return Dialog.new(self, config)
end

-- Крестик: спросить подтверждение и уничтожить окно.
function Window:RequestClose()
	if self.Config.ConfirmClose == false then
		self:Destroy()
		return
	end
	self:Dialog({
		Title = `Close {self.Title}?`,
		Content = "The script stops and features turn off. Run it again to get the menu back.",
		Icon = "x",
		Type = "Danger",
		Buttons = {
			{ Title = "Cancel", Variant = "Secondary" },
			{
				Title = "Close",
				Variant = "Danger",
				Callback = function()
					self:Destroy()
				end,
			},
		},
	})
end

function Window:SetStatus(text: string, token: string?)
	self.Layout:SetStatus(text, token)
end

function Window:SetUser(user: { [string]: any }?)
	self.Config.User = user
	self.Layout:SetUser(user)
end

function Window:SetTitle(title: string)
	self.Title = title
	self.Layout:SetTitle(title)
end

function Window:SetAuthor(author: string?)
	self.Config.Author = author
	self.Layout:SetAuthor(author)
end

function Window:SetSize(size: UDim2)
	local base = Vector2.new(size.X.Offset, size.Y.Offset)
	if self.Maximized then
		-- запомнить на потом: применится, когда окно вернут из разворота
		self._restore = { Size = base, Position = (self._restore and self._restore.Position) or UDim2.fromScale(0.5, 0.5) }
		return
	end
	self.Holder.Size = UDim2.fromOffset(base.X, base.Y)
	self:_setBaseSize(base)
end

function Window:EditOpenButton(config: { [string]: any })
	self.OpenButton:Edit(config)
end

function Window:Destroy()
	if self.Destroyed then
		return
	end
	for _, tab in table.clone(self.Tabs) do
		tab:Destroy()
	end
	if self.Library and self.Library._removeWindow then
		self.Library:_removeWindow(self)
	end
	Component.Destroy(self)
	self.Opened:DisconnectAll()
	self.Hidden:DisconnectAll()
	self.TabSelected:DisconnectAll()
	self.Resized:DisconnectAll()
	self.MaximizeChanged:DisconnectAll()
end

return Window

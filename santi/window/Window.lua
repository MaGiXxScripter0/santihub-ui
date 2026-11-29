-- Окно: ScreenGui, рамка с тенью, вид (Layout), вкладки, слой оверлеев, масштаб,
-- открытие/скрытие по клавише, перетаскивание, поиск, диалоги.
--
-- Config: Title, Author, Icon, Version, Layout ("Compact" | "Sidebar"), Size (UDim2),
--         ToggleKey, Columns, AutoScale (true), Scale, Search (true), StatusBar (true), Status,
--         User { Name, Initials, Avatar, Status, StatusColor, Detail }, Mascot, MascotTransparency,
--         OpenButton { Enabled, Title, Icon }, ConfirmClose (true).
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

	self.Opened = Signal.new()
	self.Hidden = Signal.new()
	self.TabSelected = Signal.new()

	local layoutClass = Window.Layouts[config.Layout or "Compact"] or Compact
	self.LayoutClass = layoutClass
	local size = config.Size or UDim2.fromOffset(layoutClass.DefaultSize.X, layoutClass.DefaultSize.Y)
	self.BaseSize = Vector2.new(size.X.Offset, size.Y.Offset)

	self:_buildFrame(layoutClass)
	self.Layout = layoutClass.new(self)
	self:Give(self.Layout)

	-- поверх вида: слой диалогов окна (затемнение в границах окна)
	self.DialogLayer = Create.Frame({
		Name = "Dialogs",
		Size = UDim2.fromScale(1, 1),
		ZIndex = 50,
		Parent = self.Root,
	})

	self.Drag = Draggable.new(self.Layout.DragHandle or self.Root, self.Holder)
	self:Give(self.Drag)

	self.Tooltip = Tooltip.new(self)
	self:Give(self.Tooltip)
	self.OpenButton = OpenButton.new(self, config.OpenButton or {})
	self:Give(self.OpenButton)

	self:_bindToggleKey()
	self:_bindScale()
	self:_animateOpen()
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
	Create.Shadow(46, 0.35, 0).Parent = holder

	local root = Create.New("Frame", {
		Name = "Root",
		Size = UDim2.fromScale(1, 1),
		ClipsDescendants = true,
		ZIndex = 1,
		Theme = { BackgroundColor3 = "Window" },
		Parent = holder,
	}, {
		Create.Corner(layoutClass.Radius),
		Create.Stroke("Outline", Tokens.Alpha.Outline),
	})
	self.Root = root

	-- эффекты (блик, свечение, маскот) обрезаются по скруглению: CanvasGroup это умеет
	self.Effects = Create.New("CanvasGroup", {
		Name = "Effects",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 0,
		Parent = root,
	}, {
		Create.Corner(layoutClass.Radius),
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
			local fit = math.min(viewport.X * 0.94 / self.BaseSize.X, viewport.Y * 0.9 / self.BaseSize.Y)
			scale = math.min(base, fit)
		end
		scale = math.max(scale, 0.3)
		self.Scale = scale
		if not self._animating then
			self.Scaler.Scale = scale
		end
		self.OverlayScaler.Scale = scale
		self.Overlay.Size = UDim2.fromScale(1 / scale, 1 / scale)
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

-- Открытие/скрытие с короткой анимацией масштаба.
function Window:_animateOpen()
	self._animating = true
	self.Holder.Visible = true
	self.Scaler.Scale = self.Scale * 0.96
	local tween = Create.Tween(self.Scaler, { Scale = self.Scale }, Tokens.Motion.Open)
	tween.Completed:Once(function()
		self._animating = false
		self.Scaler.Scale = self.Scale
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
	self._animating = true
	local tween = Create.Tween(self.Scaler, { Scale = self.Scale * 0.96 }, TweenInfo.new(0.12, Enum.EasingStyle.Quad))
	tween.Completed:Once(function()
		self._animating = false
		if self.Closed and not self.Destroyed then
			self.Holder.Visible = false
		end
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
	-- контент появляется с лёгким сдвигом
	tab.Page.Position = UDim2.fromOffset(0, 6)
	Create.Tween(tab.Page, { Position = UDim2.fromOffset(0, 0) }, Tokens.Motion.Switch)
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
	self.BaseSize = Vector2.new(size.X.Offset, size.Y.Offset)
	self.Holder.Size = UDim2.fromOffset(self.BaseSize.X, self.BaseSize.Y)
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
end

return Window

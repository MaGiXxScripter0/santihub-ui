-- Базовый класс вида окна. Вид рисует «хром» (шапку, навигацию, подвал) и отдаёт окну:
--   Pages          — куда класть страницы вкладок;
--   DragHandle     — за что таскать окно;
--   CreateTabButton(tab) → объект кнопки (SetActive, SetTitle, SetLocked, Destroy);
--   AddGroup(title) → { Order } для группы вкладок (Window:Section);
--   SetStatus, SetUser, SetTitle, SetAuthor — данные в шапке/подвале;
--   SetMaximized — иконка кнопки разворота.
local Class = require("../../core/Class")
local Component = require("../../core/Component")
local Buttons = require("../../core/Buttons")
local Create = require("../../core/Create")
local Icons = require("../../core/Icons")
local Tokens = require("../../core/Tokens")

local Layout = Class.extend(Component, "Layout")

Layout.Name = "Base"
Layout.NavWidth = 0 -- ширина боковой навигации (уменьшает ширину страниц)
Layout.PagePadding = { 16, 18, 18, 18 } -- сверху, справа, снизу, слева
Layout.ShowPageHeader = false -- заголовок вкладки крупно над карточками
Layout.Radius = Tokens.Radius.Window
Layout.DefaultSize = Vector2.new(760, 520)

function Layout:init(window: any)
	Component.init(self)
	self.Window = window
	self.Groups = 0
	self.Pages = nil :: Frame?
	self.DragHandle = nil :: GuiObject?
	self:Build(window.Root)
end

function Layout:Build(_root: Frame)
	error(`{self.ClassName}: Build() не определён`)
end

function Layout:CreateTabButton(_tab: any): any
	error(`{self.ClassName}: CreateTabButton() не определён`)
end

-- Группа вкладок: следующие вкладки группы получают LayoutOrder после неё.
function Layout:AddGroup(_title: string): { Order: number }
	self.Groups += 1
	return { Order = self.Groups * 1000 }
end

function Layout:SetStatus(_text: string, _token: string?) end
function Layout:SetUser(_user: { [string]: any }?) end
function Layout:SetTitle(_title: string) end
function Layout:SetAuthor(_author: string?) end
function Layout:OnTabSelected(_tab: any) end

-- Кнопка-иконка в шапке. Нажатие отмечается в окне, чтобы клик по кнопке
-- не засчитался как двойной клик по шапке (разворот).
function Layout:HeaderButton(icon: string, size: number?, props: { [string]: any }?, callback: () -> ()): TextButton
	local window = self.Window
	local button = Buttons.Icon(icon, size, props)
	button.MouseButton1Down:Connect(function()
		window:_markButton()
	end)
	button.Activated:Connect(callback)
	return button
end

-- Кнопка «на весь экран» (если окно это разрешает); иконку меняет SetMaximized.
function Layout:MaximizeButton(size: number?, props: { [string]: any }?): TextButton?
	local window = self.Window
	if window.Config.Maximizable == false then
		return nil
	end
	local button = self:HeaderButton("maximize-2", size, props, function()
		window:ToggleMaximize()
	end)
	self.Maximize = button
	return button
end

function Layout:SetMaximized(maximized: boolean)
	local icon = self.Maximize and self.Maximize:FindFirstChild("Icon") :: ImageLabel?
	if icon then
		icon.Image = Icons.Get(if maximized then "minimize-2" else "maximize-2") or ""
		-- короткий «поворот» иконки при смене состояния
		icon.Rotation = if maximized then -90 else 90
		Create.Tween(icon, { Rotation = 0 }, Tokens.Motion.Slide)
	end
end

-- Логотип: иконка из конфига окна (lucide или rbxassetid), по умолчанию щит.
function Layout:Logo(size: number, props: { [string]: any }?): ImageLabel
	return Icons.Image(self.Window.Config.Icon or "shield", size, "Accent", props)
end

-- Подсказка клавиши: «[RightShift] to hide».
function Layout:KeyHint(parent: Instance, order: number): Frame
	local holder = Create.Frame({
		Name = "KeyHint",
		Size = UDim2.fromScale(0, 1),
		AutomaticSize = Enum.AutomaticSize.X,
		LayoutOrder = order,
		Parent = parent,
	}, {
		Create.List(Enum.FillDirection.Horizontal, 6, { VerticalAlignment = Enum.VerticalAlignment.Center }),
	})
	local key = Create.New("Frame", {
		Name = "Key",
		Size = UDim2.fromOffset(0, 18),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		LayoutOrder = 1,
		Parent = holder,
	}, {
		Create.Corner(5),
		Create.Stroke("Outline", 0.9),
		Create.Padding(0, 6, 0, 6),
	})
	self.KeyLabel = Create.Text({
		Text = self.Window:GetToggleKeyName(),
		Size = UDim2.fromScale(0, 1),
		AutomaticSize = Enum.AutomaticSize.X,
		TextSize = Tokens.Text.Caption,
		Theme = { TextColor3 = "TextSoft" },
		Parent = key,
	})
	Create.Text({
		Text = "to hide",
		Size = UDim2.fromScale(0, 1),
		AutomaticSize = Enum.AutomaticSize.X,
		TextSize = Tokens.Text.Small,
		LayoutOrder = 2,
		Theme = { TextColor3 = "TextMuted" },
		Parent = holder,
	})
	return holder
end

function Layout:SetToggleKeyName(name: string)
	if self.KeyLabel then
		self.KeyLabel.Text = name
	end
end

-- Точка статуса (зелёная/жёлтая/красная).
function Layout:Dot(size: number, token: string, order: number, parent: Instance): Frame
	return Create.New("Frame", {
		Name = "Dot",
		Size = UDim2.fromOffset(size, size),
		LayoutOrder = order,
		Theme = { BackgroundColor3 = token },
		Parent = parent,
	}, {
		Create.Corner(Tokens.Radius.Pill),
	})
end

return Layout

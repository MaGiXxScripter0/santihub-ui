-- Базовая строка элемента: название и описание слева, контрол справа (или под текстом),
-- разделитель снизу, состояния «заблокировано» и «найдено поиском».
--
-- Наследник переопределяет Build(): вызывает self:BuildRow{...} и кладёт контрол в self.Slot.
local Class = require("../core/Class")
local Component = require("../core/Component")
local Create = require("../core/Create")
local Icons = require("../core/Icons")
local Theme = require("../core/Theme")
local Tokens = require("../core/Tokens")

local Element = Class.extend(Component, "Element")
Element.Kind = "Element" -- подпись типа в результатах поиска

export type RowOptions = {
	Stacked: boolean?, -- контрол под текстом на всю ширину (Slider, Input, ProgressBar)
	Icon: any?, -- иконка в плашке слева
	Interactive: boolean?, -- вся строка кликабельна (Button)
}

function Element:init(container: any, config: { [string]: any })
	Component.init(self)
	self.Container = container
	self.Window = container.Window
	self.Tab = container.Tab
	self.Config = config
	self.Title = config.Title or ""
	self.Desc = config.Desc
	self.Callback = config.Callback or function(...) end
	self.Locked = false
	self:Build()
	if config.Locked then
		self:Lock(if typeof(config.Locked) == "string" then config.Locked else config.LockedTitle)
	end
	if config.Tooltip and self.Window and self.Window.Tooltip then
		self.Window.Tooltip:Attach(self, self.Root, config.Tooltip)
	end
end

-- Переопределяется наследником.
function Element:Build()
	self:BuildRow({})
end

-- Вызов колбэка без падения всей библиотеки при ошибке в коде пользователя.
function Element:Fire(...)
	local callback = self.Callback
	local args = table.pack(...)
	task.spawn(function()
		local ok, err = pcall(callback, table.unpack(args, 1, args.n))
		if not ok then
			warn(`[SantiUI] {self.Kind} «{self.Title}»: {err}`)
		end
	end)
end

function Element:BuildRow(options: RowOptions)
	local stacked = options.Stacked == true

	local root = Create.Frame({
		Name = self.Kind,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
	})
	self.Root = root

	-- подсветка (поиск) лежит под содержимым и выступает за края строки
	self.HighlightFrame = Create.New("Frame", {
		Name = "Highlight",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(-8, 3),
		Size = UDim2.new(1, 16, 1, -6),
		ZIndex = 0,
		Theme = { BackgroundColor3 = "Accent" },
		Parent = root,
	}, {
		Create.Corner(Tokens.Radius.Row),
		Create.Stroke("Accent", 1),
	})

	-- Высота строки: отступы RowPad сверху/снизу + текст не ниже (Row - 2·RowPad).
	-- Минимум — на блоке текста, не на Content: UISizeConstraint у Content с AutomaticSize
	-- применялся к содержимому без отступов, и строка выходила 62 px вместо 40.
	local content = Create.Frame({
		Name = "Content",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		ZIndex = 1,
		Parent = root,
	}, {
		Create.Padding(Tokens.Size.RowPad, 0, Tokens.Size.RowPad, 0),
	})
	self.Content = content

	local layout = Create.List(
		if stacked then Enum.FillDirection.Vertical else Enum.FillDirection.Horizontal,
		if stacked then 9 else Tokens.Size.Gap,
		{ VerticalAlignment = Enum.VerticalAlignment.Center }
	)
	layout.Parent = content

	-- верхняя строка: [иконка] текст [контрол, если не stacked]
	local line = content
	if stacked then
		line = Create.Frame({
			Name = "Line",
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = 1,
			Parent = content,
		}, {
			Create.List(Enum.FillDirection.Horizontal, Tokens.Size.Gap, { VerticalAlignment = Enum.VerticalAlignment.Center }),
		})
	end

	if options.Icon then
		local box = Create.New("Frame", {
			Name = "IconBox",
			Size = UDim2.fromOffset(30, 30),
			LayoutOrder = 0,
			Theme = { BackgroundColor3 = "Surface" },
			Parent = line,
		}, {
			Create.Corner(9),
			Create.Stroke("Outline", Tokens.Alpha.CardOutline),
			Icons.Image(options.Icon, Tokens.Size.Icon, "Icon", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
			}),
		})
		self.IconBox = box
	end

	local text = Create.Frame({
		Name = "Text",
		Size = UDim2.new(0, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = 1,
		Parent = line,
	}, {
		Create.List(Enum.FillDirection.Vertical, 2, { VerticalAlignment = Enum.VerticalAlignment.Center }),
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
		Create.New("UISizeConstraint", { MinSize = Vector2.new(0, Tokens.Size.Row - Tokens.Size.RowPad * 2) }),
	})
	self.TitleLabel = Create.Text({
		Name = "Title",
		Text = self.Title,
		Visible = self.Title ~= "",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true,
		FontFace = Tokens.Font(Tokens.Weight.Medium),
		LayoutOrder = 1,
		Parent = text,
	})
	self.DescLabel = Create.Text({
		Name = "Desc",
		Text = self.Desc or "",
		Visible = self.Desc ~= nil and self.Desc ~= "",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true,
		TextSize = Tokens.Text.Small,
		LayoutOrder = 2,
		Theme = { TextColor3 = "TextMuted" },
		Parent = text,
	})

	-- место для контрола
	self.Slot = Create.Frame({
		Name = "Slot",
		Size = if stacked then UDim2.new(1, 0, 0, 0) else UDim2.new(0, 0, 0, 0),
		AutomaticSize = if stacked then Enum.AutomaticSize.Y else Enum.AutomaticSize.XY,
		LayoutOrder = if stacked then 2 else 3,
		Parent = if stacked then content else line,
	}, {
		Create.List(Enum.FillDirection.Horizontal, 8, {
			VerticalAlignment = Enum.VerticalAlignment.Center,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
		}),
	})

	-- разделитель с соседней строкой; видимость решает контейнер
	self.Divider = Create.New("Frame", {
		Name = "Divider",
		BorderSizePixel = 0,
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundTransparency = Tokens.Alpha.Divider,
		ZIndex = 2,
		Theme = { BackgroundColor3 = "Outline" },
		Parent = root,
	})

	if options.Interactive then
		local hit = Create.Hitbox({ Name = "Hit", ZIndex = 4, Parent = root })
		self.Hit = hit
		self:Give(hit.MouseEnter:Connect(function()
			if not self.Locked then
				Create.Tween(self.HighlightFrame, { BackgroundTransparency = 0.96 }, Tokens.Motion.Hover)
				Theme.Rebind(self.HighlightFrame, "BackgroundColor3", "Outline")
			end
		end))
		self:Give(hit.MouseLeave:Connect(function()
			Create.Tween(self.HighlightFrame, { BackgroundTransparency = 1 }, Tokens.Motion.Hover)
		end))
		-- нажатие: строка коротко «вдавливается» подсветкой
		self:Give(hit.MouseButton1Down:Connect(function()
			if not self.Locked then
				Theme.Rebind(self.HighlightFrame, "BackgroundColor3", "Outline")
				Create.Tween(self.HighlightFrame, { BackgroundTransparency = 0.92 }, Tokens.Motion.Press)
			end
		end))
		self:Give(hit.MouseButton1Up:Connect(function()
			Create.Tween(self.HighlightFrame, { BackgroundTransparency = 0.96 }, Tokens.Motion.Switch)
		end))
	end

	self:_hideHighlightStroke()
	return root
end

function Element:_hideHighlightStroke()
	local stroke = self.HighlightFrame and self.HighlightFrame:FindFirstChildOfClass("UIStroke")
	if stroke then
		stroke.Transparency = 1
	end
end

function Element:SetTitle(title: string)
	self.Title = title
	if self.TitleLabel then
		self.TitleLabel.Text = title
		self.TitleLabel.Visible = title ~= ""
	end
end

function Element:SetDesc(desc: string?)
	self.Desc = desc
	if self.DescLabel then
		self.DescLabel.Text = desc or ""
		self.DescLabel.Visible = desc ~= nil and desc ~= ""
	end
end

-- Заблокировать: строка затемняется, поверх — замок и причина («Premium only»).
function Element:Lock(reason: string?)
	self.Locked = true
	if not self.Root then
		return
	end
	if not self.LockOverlay then
		local overlay = Create.New("TextButton", {
			Name = "Locked",
			Text = "",
			AutoButtonColor = false,
			Position = UDim2.fromOffset(-8, 3),
			Size = UDim2.new(1, 16, 1, -6),
			BackgroundTransparency = 0.22,
			ZIndex = 20,
			Theme = { BackgroundColor3 = "Overlay" },
			Parent = self.Root,
		}, {
			Create.Corner(Tokens.Radius.Row),
			Create.List(Enum.FillDirection.Horizontal, 8, {
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				VerticalAlignment = Enum.VerticalAlignment.Center,
			}),
			Icons.Image("lock", 14, "TextSoft", { ZIndex = 21, LayoutOrder = 1 }),
		})
		self.LockLabel = Create.Text({
			Text = "",
			AutomaticSize = Enum.AutomaticSize.XY,
			ZIndex = 21,
			LayoutOrder = 2,
			Theme = { TextColor3 = "TextSoft" },
			Parent = overlay,
		})
		self.LockOverlay = overlay
	end
	self.LockLabel.Text = reason or "Locked"
	self.LockOverlay.Visible = true
end

function Element:Unlock()
	self.Locked = false
	if self.LockOverlay then
		self.LockOverlay.Visible = false
	end
end

-- Подсветить строку (переход из поиска): синяя рамка, которая плавно гаснет.
function Element:Highlight()
	local frame = self.HighlightFrame
	if not frame then
		return
	end
	local stroke = frame:FindFirstChildOfClass("UIStroke")
	Theme.Rebind(frame, "BackgroundColor3", "Accent")
	frame.BackgroundTransparency = 0.92
	if stroke then
		stroke.Transparency = 0.45
	end
	task.delay(1.4, function()
		if self.Destroyed then
			return
		end
		Create.Tween(frame, { BackgroundTransparency = 1 }, Tokens.Motion.Open)
		if stroke then
			Create.Tween(stroke, { Transparency = 1 }, Tokens.Motion.Open)
		end
	end)
end

function Element:SetVisible(visible: boolean)
	Component.SetVisible(self, visible)
	if self.Container then
		self.Container:_refreshDividers()
	end
end

-- Текст для поиска (заголовок + описание).
function Element:SearchText(): string
	return string.lower(self.Title .. " " .. (self.Desc or ""))
end

function Element:Destroy()
	if self.Destroyed then
		return
	end
	if self.Container and self.Container._removeElement then
		self.Container:_removeElement(self)
	end
	Component.Destroy(self)
end

return Element

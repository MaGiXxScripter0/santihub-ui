-- Вид «Sidebar» (вариант A): боковое меню с группами вкладок и плашкой пользователя,
-- шапка с хлебными крошками и поиском по центру, крупный заголовок вкладки,
-- маскот фоном в правом нижнем углу (Config.Mascot).
local Class = require("../../core/Class")
local Layout = require("./Layout")
local Buttons = require("../../core/Buttons")
local Create = require("../../core/Create")
local Icons = require("../../core/Icons")
local Theme = require("../../core/Theme")
local Tokens = require("../../core/Tokens")

local Sidebar = Class.extend(Layout, "Sidebar")
Sidebar.Name = "Sidebar"
Sidebar.NavWidth = Tokens.Size.SidebarWidth
Sidebar.Radius = 16
Sidebar.DefaultSize = Vector2.new(820, 548)
Sidebar.MinSize = Vector2.new(600, 380) -- меньше — не влезают поиск в шапке и одна колонка карточек
Sidebar.ShowPageHeader = true
Sidebar.PagePadding = { 20, 22, 20, 22 }

local HEADER = Tokens.Size.Header

-- Пункт бокового меню: иконка, название, бейдж справа.
local NavButton = Class.extend(nil, "SidebarNavButton")

function NavButton:init(layout: any, tab: any)
	self.Tab = tab
	local order = if tab.Group then tab.Group.Order + layout:_nextInGroup(tab.Group) else layout:_nextInGroup(nil)
	local button = Create.New("TextButton", {
		Name = tab.Title,
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.new(1, 0, 0, 30),
		BackgroundTransparency = 1,
		LayoutOrder = order,
		Theme = { BackgroundColor3 = "NavActive" },
		Parent = layout.Nav,
	}, {
		Create.Corner(Tokens.Radius.Field),
		Create.Padding(0, 8, 0, 8),
		Create.List(Enum.FillDirection.Horizontal, 9, { VerticalAlignment = Enum.VerticalAlignment.Center }),
	})
	self.Icon = Icons.Image(tab.Icon or "circle", Tokens.Size.Icon, "Icon", { LayoutOrder = 1, Parent = button })
	self.Label = Create.Text({
		Text = tab.Title,
		Size = UDim2.fromScale(0, 1),
		TextTruncate = Enum.TextTruncate.AtEnd,
		LayoutOrder = 2,
		Theme = { TextColor3 = "Icon" },
		Parent = button,
	}, {
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
	})
	self.Badge = Create.Text({
		Text = tab.Config.Badge or "",
		Size = UDim2.fromScale(0, 1),
		AutomaticSize = Enum.AutomaticSize.X,
		TextSize = Tokens.Text.Caption,
		LayoutOrder = 3,
		Theme = { TextColor3 = "TextMuted" },
		Parent = button,
	})
	self.LockIcon = Icons.Image("lock", 12, "TextDisabled", { LayoutOrder = 4, Visible = tab.Locked, Parent = button })
	self.Button = button
	self.Connection = button.Activated:Connect(function()
		tab:Select()
	end)
	self.HoverIn = button.MouseEnter:Connect(function()
		if not tab.Selected then
			Create.Tween(button, { BackgroundTransparency = 0.5 }, Tokens.Motion.Hover)
		end
	end)
	self.HoverOut = button.MouseLeave:Connect(function()
		if not tab.Selected then
			Create.Tween(button, { BackgroundTransparency = 1 }, Tokens.Motion.Hover)
		end
	end)
end

function NavButton:SetActive(active: boolean)
	local info = Tokens.Motion.Switch
	Create.Tween(self.Button, { BackgroundTransparency = if active then 0 else 1 }, info)
	Theme.Rebind(self.Label, "TextColor3", if active then "Text" else "Icon", info)
	Theme.Rebind(self.Icon, "ImageColor3", if active then "Text" else "Icon", info)
end

function NavButton:SetTitle(title: string)
	self.Label.Text = title
end

function NavButton:SetBadge(badge: string?)
	self.Badge.Text = badge or ""
end

function NavButton:SetLocked(locked: boolean)
	self.LockIcon.Visible = locked
end

function NavButton:Destroy()
	self.Connection:Disconnect()
	self.HoverIn:Disconnect()
	self.HoverOut:Disconnect()
	self.Button:Destroy()
end

function Sidebar:_nextInGroup(group: any?): number
	self._counters = self._counters or {}
	local key = if group then group.Order else 0
	self._counters[key] = (self._counters[key] or 0) + 1
	return self._counters[key]
end

function Sidebar:Build(root: Frame)
	self:_buildAside(root)
	self:_buildMain(root)
end

function Sidebar:_buildAside(root: Frame)
	local window = self.Window
	local config = window.Config

	local aside = Create.New("Frame", {
		Name = "Sidebar",
		Size = UDim2.new(0, Sidebar.NavWidth, 1, 0),
		ClipsDescendants = true,
		ZIndex = 2,
		Theme = { BackgroundColor3 = "Sidebar" },
		Parent = root,
	}, {
		window:Corner(),
	})
	-- правая часть сайдбара без скругления + граница с контентом
	Create.New("Frame", {
		Name = "Square",
		BorderSizePixel = 0,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.new(0, Sidebar.Radius, 1, 0),
		Theme = { BackgroundColor3 = "Sidebar" },
		Parent = aside,
	})
	Create.New("Frame", {
		Name = "Border",
		BorderSizePixel = 0,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.new(0, 1, 1, 0),
		BackgroundTransparency = Tokens.Alpha.Divider,
		ZIndex = 3,
		Theme = { BackgroundColor3 = "Outline" },
		Parent = aside,
	})
	-- мягкое синее свечение снизу слева, под плашкой пользователя
	Create.Glow({
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0, 10, 1, 10),
		Size = UDim2.fromOffset(380, 260),
		ImageTransparency = 0.8,
		ZIndex = 1,
		Parent = aside,
	})

	local content = Create.Frame({
		Name = "Content",
		Size = UDim2.fromScale(1, 1),
		ZIndex = 4,
		Parent = aside,
	}, {
		Create.Padding(14, 10, 10, 10),
		Create.List(Enum.FillDirection.Vertical, 12),
	})

	-- логотип, название, версия
	local brand = Create.Frame({
		Name = "Brand",
		Size = UDim2.new(1, 0, 0, 24),
		LayoutOrder = 1,
		Parent = content,
	}, {
		Create.Padding(0, 6, 0, 6),
		Create.List(Enum.FillDirection.Horizontal, 8, { VerticalAlignment = Enum.VerticalAlignment.Center }),
	})
	self:Logo(20, { LayoutOrder = 1, Parent = brand })
	self.TitleLabel = Create.Text({
		Text = config.Title or "SantiHub",
		Size = UDim2.fromScale(0, 1),
		TextSize = Tokens.Text.Large,
		FontFace = Tokens.Font(Tokens.Weight.SemiBold),
		TextTruncate = Enum.TextTruncate.AtEnd,
		LayoutOrder = 2,
		Parent = brand,
	}, {
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
	})
	if config.Version then
		Create.New("Frame", {
			Name = "Version",
			Size = UDim2.fromOffset(0, 18),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			LayoutOrder = 3,
			Parent = brand,
		}, {
			Create.Corner(6),
			Create.Stroke("Outline", Tokens.Alpha.Outline),
			Create.Padding(0, 6, 0, 6),
			Create.Text({
				Text = config.Version,
				Size = UDim2.fromScale(0, 1),
				AutomaticSize = Enum.AutomaticSize.X,
				TextSize = Tokens.Text.Caption,
				Theme = { TextColor3 = "TextMuted" },
			}),
		})
	end

	-- меню вкладок
	local nav = Create.New("ScrollingFrame", {
		Name = "Nav",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 0),
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ScrollBarThickness = 2,
		ScrollBarImageTransparency = Tokens.Alpha.Scrollbar,
		LayoutOrder = 2,
		Parent = content,
	}, {
		Create.List(Enum.FillDirection.Vertical, 2),
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
	})
	self.Nav = nav

	-- плашка пользователя
	local user = Create.Frame({
		Name = "User",
		Size = UDim2.new(1, 0, 0, 46),
		LayoutOrder = 3,
		Visible = config.User ~= nil,
		Parent = content,
	})
	Create.New("Frame", {
		Name = "Line",
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundTransparency = Tokens.Alpha.Divider,
		Theme = { BackgroundColor3 = "Outline" },
		Parent = user,
	})
	local row = Create.Frame({ Size = UDim2.fromScale(1, 1), Parent = user }, {
		Create.Padding(9, 8, 0, 8),
		Create.List(Enum.FillDirection.Horizontal, 9, { VerticalAlignment = Enum.VerticalAlignment.Center }),
	})
	local avatar = Create.New("Frame", {
		Name = "Avatar",
		Size = UDim2.fromOffset(26, 26),
		LayoutOrder = 1,
		Theme = { BackgroundColor3 = "Surface" },
		Parent = row,
	}, {
		Create.Corner(Tokens.Radius.Pill),
		Create.Stroke("Outline", 0.92),
	})
	self.AvatarImage = Create.New("ImageLabel", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Visible = false,
		Parent = avatar,
	}, { Create.Corner(Tokens.Radius.Pill) })
	self.Initials = Create.Text({
		Size = UDim2.fromScale(1, 1),
		TextSize = 10,
		FontFace = Tokens.Font(Tokens.Weight.SemiBold),
		TextXAlignment = Enum.TextXAlignment.Center,
		Parent = avatar,
	})
	local lines = Create.Frame({
		Size = UDim2.fromScale(0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = 2,
		Parent = row,
	}, {
		Create.List(Enum.FillDirection.Vertical, 1),
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
	})
	self.UserName = Create.Text({
		Size = UDim2.new(1, 0, 0, 15),
		TextSize = Tokens.Text.Small,
		FontFace = Tokens.Font(Tokens.Weight.Medium),
		TextTruncate = Enum.TextTruncate.AtEnd,
		LayoutOrder = 1,
		Parent = lines,
	})
	-- статус (Premium — золотом) и деталь («· 30d left») серым
	self.UserStatus = Create.Text({
		Size = UDim2.new(1, 0, 0, 14),
		TextSize = Tokens.Text.Caption,
		RichText = true,
		TextTruncate = Enum.TextTruncate.AtEnd,
		LayoutOrder = 2,
		Theme = { TextColor3 = "Warning" },
		Parent = lines,
	})
	self.UserBlock = user
	self:SetUser(config.User)
end

function Sidebar:_buildMain(root: Frame)
	local window = self.Window
	local config = window.Config
	local nav = Sidebar.NavWidth

	local main = Create.Frame({
		Name = "Main",
		Position = UDim2.fromOffset(nav, 0),
		Size = UDim2.new(1, -nav, 1, 0),
		ZIndex = 2,
		Parent = root,
	})

	-- маскот и свечение за ним — в своём CanvasGroup (обрезка по скруглённому углу).
	-- Это только фоновая картинка: остальное окно в CanvasGroup не лежит и остаётся чётким.
	if config.Mascot then
		local clip = Create.New("CanvasGroup", {
			Name = "MascotClip",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.fromScale(1, 1),
			ZIndex = 0,
			Parent = window.Effects,
		}, {
			window:Corner(),
		})
		Create.Glow({
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, 90, 1, 110),
			Size = UDim2.fromOffset(520, 480),
			ImageTransparency = 0.84,
			Parent = clip,
		})
		local mascot = Create.New("ImageLabel", {
			Name = "Mascot",
			BackgroundTransparency = 1,
			Image = Icons.Get(config.Mascot) or "",
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, -4, 1, 0),
			-- высота — 70 % окна, ширина — по пропорциям картинки
			Size = UDim2.fromScale(1, 0.7),
			ScaleType = Enum.ScaleType.Fit,
			ImageTransparency = config.MascotTransparency or 0.68,
			Parent = clip,
		}, {
			Create.New("UIAspectRatioConstraint", {
				AspectRatio = config.MascotAspect or (307 / 460),
				DominantAxis = Enum.DominantAxis.Height,
			}),
			-- сверху плавно растворяется
			Create.Gradient({
				Rotation = 90,
				Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 1),
					NumberSequenceKeypoint.new(0.35, 0),
					NumberSequenceKeypoint.new(1, 0),
				}),
			}),
		})
		self.Mascot = mascot
	end

	-- шапка: крошки слева, поиск по центру, кнопки справа
	local header = Create.Frame({
		Name = "Header",
		Size = UDim2.new(1, 0, 0, HEADER),
		ZIndex = 3,
		Parent = main,
	})
	self.DragHandle = header
	Create.New("Frame", {
		Name = "Line",
		BorderSizePixel = 0,
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundTransparency = Tokens.Alpha.Divider,
		Theme = { BackgroundColor3 = "Outline" },
		Parent = header,
	})
	local crumbs = Create.Frame({
		Name = "Crumbs",
		Size = UDim2.new(0.5, -130, 1, 0),
		Position = UDim2.fromOffset(20, 0),
		Parent = header,
	}, {
		Create.List(Enum.FillDirection.Horizontal, 10, { VerticalAlignment = Enum.VerticalAlignment.Center }),
	})
	self.AuthorLabel = Create.Text({
		Text = config.Author or "",
		Size = UDim2.fromScale(0, 1),
		AutomaticSize = Enum.AutomaticSize.X,
		LayoutOrder = 1,
		Theme = { TextColor3 = "TextMuted" },
		Parent = crumbs,
	})
	self.Slash = Create.Text({
		Text = "/",
		Size = UDim2.fromScale(0, 1),
		AutomaticSize = Enum.AutomaticSize.X,
		LayoutOrder = 2,
		Visible = config.Author ~= nil and config.Author ~= "",
		Theme = { TextColor3 = "TextDisabled" },
		Parent = crumbs,
	})
	self.CrumbTab = Create.Text({
		Text = "",
		Size = UDim2.fromScale(0, 1),
		AutomaticSize = Enum.AutomaticSize.X,
		FontFace = Tokens.Font(Tokens.Weight.Medium),
		LayoutOrder = 3,
		Parent = crumbs,
	})

	if config.Search ~= false then
		local search = Create.New("TextButton", {
			Name = "Search",
			Text = "",
			AutoButtonColor = false,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(220, 30),
			BackgroundTransparency = Tokens.Alpha.Field,
			Theme = { BackgroundColor3 = "Outline" },
			Parent = header,
		}, {
			Create.Corner(Tokens.Radius.Field),
			Create.Stroke("Outline", Tokens.Alpha.Outline),
			Create.Padding(0, 8, 0, 10),
			Create.List(Enum.FillDirection.Horizontal, 7, { VerticalAlignment = Enum.VerticalAlignment.Center }),
			Icons.Image("search", 14, "TextMuted", { LayoutOrder = 1 }),
			Create.Text({
				Text = "Search or jump to…",
				Size = UDim2.fromScale(0, 1),
				TextSize = Tokens.Text.Small,
				LayoutOrder = 2,
				Theme = { TextColor3 = "TextMuted" },
			}, {
				Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
			}),
		})
		search.MouseButton1Down:Connect(function()
			window:_markButton()
		end)
		search.Activated:Connect(function()
			window:OpenSearch()
		end)
	end

	local buttons = Create.Frame({
		Name = "Buttons",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -12, 0, 0),
		Size = UDim2.new(0, 104, 1, 0),
		Parent = header,
	}, {
		Create.List(Enum.FillDirection.Horizontal, 4, {
			VerticalAlignment = Enum.VerticalAlignment.Center,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
		}),
	})
	-- плоские кнопки: без фона и обводки, скругление как у полей
	local function flat(button: TextButton?)
		if button then
			button:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(0, Tokens.Radius.Field)
			button:FindFirstChildOfClass("UIStroke").Enabled = false
		end
	end
	flat(self:HeaderButton("minus", 30, { LayoutOrder = 1, BackgroundTransparency = 1, Parent = buttons }, function()
		window:Close()
	end))
	flat(self:MaximizeButton(30, { LayoutOrder = 2, BackgroundTransparency = 1, Parent = buttons }))
	flat(self:HeaderButton("x", 30, { LayoutOrder = 3, BackgroundTransparency = 1, Parent = buttons }, function()
		window:RequestClose()
	end))

	self.Pages = Create.Frame({
		Name = "Pages",
		Position = UDim2.fromOffset(0, HEADER),
		Size = UDim2.new(1, 0, 1, -HEADER),
		ZIndex = 2,
		Parent = main,
	})
end

function Sidebar:CreateTabButton(tab: any): any
	return NavButton.new(self, tab)
end

-- Группа: подпись над пунктами меню.
function Sidebar:AddGroup(title: string): { Order: number }
	local group = Layout.AddGroup(self, title)
	Create.Text({
		Name = "Group",
		Text = title,
		Size = UDim2.new(1, 0, 0, 24),
		TextSize = Tokens.Text.Caption,
		TextYAlignment = Enum.TextYAlignment.Bottom,
		LayoutOrder = group.Order,
		Theme = { TextColor3 = "TextMuted" },
		Parent = self.Nav,
	}, {
		Create.Padding(0, 8, 4, 8),
	})
	return group
end

function Sidebar:OnTabSelected(tab: any)
	self.CrumbTab.Text = tab.Title
end

function Sidebar:SetUser(user: { [string]: any }?)
	self.UserBlock.Visible = user ~= nil
	if not user then
		return
	end
	local name = user.Name or "Player"
	self.UserName.Text = name
	self.Initials.Text = user.Initials or string.upper(string.sub(name, 1, 2))
	if user.Avatar then
		self.AvatarImage.Image = Icons.Get(user.Avatar) or ""
		self.AvatarImage.Visible = true
		self.Initials.Visible = false
	end
	local status = user.Status or ""
	if user.Detail then
		local muted = Theme.Color("TextMuted"):ToHex()
		status ..= ` <font color="#{muted}">· {user.Detail}</font>`
	end
	self.UserStatus.Text = status
	Theme.Rebind(self.UserStatus, "TextColor3", user.StatusColor or "Warning")
end

function Sidebar:SetTitle(title: string)
	self.TitleLabel.Text = title
end

function Sidebar:SetAuthor(author: string?)
	self.AuthorLabel.Text = author or ""
	self.Slash.Visible = author ~= nil and author ~= ""
end

return Sidebar

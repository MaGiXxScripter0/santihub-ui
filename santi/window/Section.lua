-- Секция внутри вкладки. Box = true (по умолчанию) — карточка с заголовком и строками,
-- сворачивается кликом по заголовку; Box = false — заголовок группы без рамки.
-- Config: Title, Desc, Box, Opened (true), Collapsible (true при наличии заголовка), Side.
local Class = require("../core/Class")
local Container = require("./Container")
local Create = require("../core/Create")
local Icons = require("../core/Icons")
local Services = require("../core/Services")
local Tokens = require("../core/Tokens")

local Section = Class.extend(Container, "Section")

function Section:init(tab: any, config: { [string]: any })
	Container.init(self, tab.Window, tab)
	self.Config = config
	self.Title = config.Title or ""
	self.Box = config.Box ~= false
	self.Opened = config.Opened ~= false
	self.Collapsible = self.Box and self.Title ~= "" and config.Collapsible ~= false
	self:_build()
end

function Section:_build()
	local box = self.Box
	local root = Create.New("Frame", {
		Name = if self.Title ~= "" then self.Title else "Section",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = if box then 0 else 1,
		Theme = { BackgroundColor3 = "Card" },
	}, {
		Create.Padding(0, if box then Tokens.Size.CardPadding else 2, if box then 4 else 0, if box then Tokens.Size.CardPadding else 2),
		Create.List(Enum.FillDirection.Vertical, 0),
	})
	if box then
		Create.Corner(Tokens.Radius.Card).Parent = root
		Create.Stroke("Outline", Tokens.Alpha.CardOutline).Parent = root
	end
	self.Root = root

	if self.Title ~= "" then
		self:_buildHeader(root)
	end

	self.Body = Create.Frame({
		Name = "Body",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = 2,
		Visible = self.Opened or not self.Collapsible,
		Parent = root,
	}, {
		Create.List(Enum.FillDirection.Vertical, 0),
	})
end

function Section:_buildHeader(root: Frame)
	-- Header без раскладки: в нём строка Row (текст, счётчик, шеврон) и хитбокс на всю площадь.
	-- Хитбокс нельзя класть в Row: UIListLayout учтёт его ширину (100%) и тексту с Fill
	-- останется 0 — заголовок переносится по букве и раздувает карточку.
	local header = Create.Frame({
		Name = "Header",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = 1,
		Parent = root,
	})
	local row = Create.Frame({
		Name = "Row",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = header,
	}, {
		Create.Padding(12, 0, if self.Box then 8 else 6, 0),
		Create.List(Enum.FillDirection.Horizontal, 8, { VerticalAlignment = Enum.VerticalAlignment.Center }),
	})
	local text = Create.Frame({
		Name = "Text",
		Size = UDim2.fromScale(0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = 1,
		Parent = row,
	}, {
		Create.List(Enum.FillDirection.Vertical, 3),
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
	})
	self.TitleLabel = Create.Text({
		Text = self.Title,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true,
		TextSize = Tokens.Text.Card,
		FontFace = Tokens.Font(Tokens.Weight.Bold),
		LayoutOrder = 1,
		Parent = text,
	})
	self.DescLabel = Create.Text({
		Text = self.Config.Desc or "",
		Visible = self.Config.Desc ~= nil,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true,
		TextSize = Tokens.Text.Small,
		LayoutOrder = 2,
		Theme = { TextColor3 = "TextMuted" },
		Parent = text,
	})

	if self.Collapsible then
		-- в свёрнутом виде — «N options»
		self.CountLabel = Create.Text({
			Size = UDim2.fromOffset(0, 16),
			AutomaticSize = Enum.AutomaticSize.X,
			TextSize = Tokens.Text.Small,
			Visible = false,
			LayoutOrder = 2,
			Theme = { TextColor3 = "TextMuted" },
			Parent = row,
		})
		self.Chevron = Icons.Image("chevron-down", 16, "TextMuted", {
			LayoutOrder = 3,
			Rotation = if self.Opened then 180 else 0,
			Parent = row,
		})
		local hit = Create.Hitbox({ Name = "Hit", Parent = header })
		self:Give(hit.Activated:Connect(function()
			self:ToggleOpened()
		end))
	end

	-- линия под заголовком открытой карточки
	self.HeaderLine = Create.New("Frame", {
		Name = "HeaderLine",
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundTransparency = Tokens.Alpha.Divider,
		LayoutOrder = 1,
		Visible = self.Box and self.Opened,
		Theme = { BackgroundColor3 = "Outline" },
		Parent = root,
	})
	header.LayoutOrder = 0
end

function Section:_body(): Instance
	return self.Body
end

function Section:_changed()
	if self.CountLabel then
		local count = #self.Elements
		self.CountLabel.Text = if count == 1 then "1 option" else `{count} options`
	end
	if self.HeaderLine then
		self.HeaderLine.Visible = self.Box and self.Body.Visible and #self.Elements > 0
	end
end

function Section:Open()
	self:_setOpened(true)
end

function Section:Close()
	self:_setOpened(false)
end

-- (не Toggle: это имя занято фабрикой переключателя section:Toggle{...})
function Section:ToggleOpened()
	self:_setOpened(not self.Opened)
end

function Section:_setOpened(opened: boolean)
	if not self.Collapsible or opened == self.Opened then
		return
	end
	self.Opened = opened
	if self.CountLabel then
		self.CountLabel.Visible = not opened
	end
	if self.Chevron then
		Create.Tween(self.Chevron, { Rotation = if opened then 180 else 0 }, Tokens.Motion.Switch)
	end
	self:_animateBody(opened)
	self:_changed()
end

-- Плавно раскрыть/свернуть тело: на время анимации высота фиксированная и всё лишнее
-- обрезается, потом снова AutomaticSize (строки могут меняться по высоте).
function Section:_animateBody(opened: boolean)
	local body = self.Body
	local list = body:FindFirstChildOfClass("UIListLayout")
	self._collapseId = (self._collapseId or 0) + 1
	local id = self._collapseId

	local function finish()
		body.ClipsDescendants = false
		body.AutomaticSize = Enum.AutomaticSize.Y
		body.Size = UDim2.new(1, 0, 0, 0)
		body.Visible = opened
		self:_changed()
	end

	-- текущий масштаб окна (во время его собственной анимации отличается от window.Scale)
	local scaler = self.Window and self.Window.Scaler
	local scale = math.max(if scaler then scaler.Scale else 1, 0.01)
	local function contentHeight(): number
		return if list then list.AbsoluteContentSize.Y / scale else 0
	end

	if not list or not body:IsDescendantOf(game) then
		finish()
		return
	end
	local from = if body.Visible then body.AbsoluteSize.Y / scale else 0
	body.Visible = true
	body.ClipsDescendants = true
	body.AutomaticSize = Enum.AutomaticSize.None
	body.Size = UDim2.new(1, 0, 0, from)

	task.spawn(function()
		local target = if opened then contentHeight() else 0
		if opened and target <= 0 then
			-- раскладка ещё не посчитана (тело было скрыто) — ждём кадр
			Services.RunService.Heartbeat:Wait()
			target = contentHeight()
		end
		if self._collapseId ~= id or self.Destroyed then
			return
		end
		local tween = Create.Tween(body, { Size = UDim2.new(1, 0, 0, target) }, Tokens.Motion.Collapse)
		tween.Completed:Once(function()
			if self._collapseId == id and not self.Destroyed then
				finish()
			end
		end)
	end)
end

function Section:SetTitle(title: string)
	self.Title = title
	if self.TitleLabel then
		self.TitleLabel.Text = title
	end
end

function Section:SetDesc(desc: string?)
	if self.DescLabel then
		self.DescLabel.Text = desc or ""
		self.DescLabel.Visible = desc ~= nil and desc ~= ""
	end
end

function Section:Destroy()
	if self.Destroyed then
		return
	end
	if self.Tab and self.Tab._removeSection then
		self.Tab:_removeSection(self)
	end
	Container.Destroy(self)
end

return Section

-- Экран ключа: слева панель с заголовком, маскотом и подписью «Protected by …»,
-- справа поле ключа, «Remember this key», Continue и кнопки Get key / Discord.
--
-- Config: Title, Headline, Note, Footer, Icon, Mascot, MascotAspect, Placeholder,
--         Validate(key) -> (ok, message?) — может ждать (запрос к серверу ключей),
--         GetKey (ссылка — копируется, или функция), Discord (ссылка или функция),
--         SaveKey (true) + File — где хранить ключ, Remember (true).
-- API: :Wait() -> ключ или nil (окно закрыли), :Close().
local Class = require("../core/Class")
local Component = require("../core/Component")
local Buttons = require("../core/Buttons")
local Create = require("../core/Create")
local Icons = require("../core/Icons")
local Services = require("../core/Services")
local Signal = require("../core/Signal")
local Theme = require("../core/Theme")
local Tokens = require("../core/Tokens")

local KeySystem = Class.extend(Component, "KeySystem")

local WIDTH, HEIGHT, PANEL = 740, 430, 290

-- Работа с файлом ключа через функции экзекутора (если их нет — просто не сохраняем).
local function readKey(file: string): string?
	local ok, text = pcall(function()
		if (isfile :: any)(file) then
			return (readfile :: any)(file)
		end
		return nil
	end)
	if ok and typeof(text) == "string" and text ~= "" then
		return (string.gsub(text, "%s", ""))
	end
	return nil
end

local function writeKey(file: string, key: string?)
	pcall(function()
		local folder = string.match(file, "^(.*)/[^/]+$")
		if folder and not (isfolder :: any)(folder) then
			(makefolder :: any)(folder)
		end
		if key then
			(writefile :: any)(file, key)
		elseif (isfile :: any)(file) then
			(delfile :: any)(file)
		end
	end)
end

KeySystem.ReadSavedKey = readKey

-- Ссылку — в буфер обмена, функцию — вызвать.
local function act(target: any, notify: ((string) -> ())?)
	if typeof(target) == "function" then
		task.spawn(target)
	elseif typeof(target) == "string" then
		local ok = pcall(function()
			(setclipboard :: any)(target)
		end)
		if notify then
			notify(if ok then "Link copied to clipboard" else target)
		end
	end
end

function KeySystem:init(config: { [string]: any }, library: any?)
	Component.init(self)
	self.Config = config
	self.Library = library
	self.Finished = Signal.new()
	self.File = config.File or "santiui/key.txt"
	self.Remember = config.Remember ~= false

	local gui = Create.New("ScreenGui", {
		Name = tostring(math.random(1e8, 1e9)),
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 1002,
	})
	gui.Parent = Services.GuiParent()
	self:Give(gui)

	local dim = Create.New("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 0.4,
		Theme = { BackgroundColor3 = "Overlay" },
		Parent = gui,
	})
	self.Root = dim

	local holder = Create.Frame({
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(WIDTH, HEIGHT),
		Parent = dim,
	})
	local scale = Create.New("UIScale", { Parent = holder })
	local camera = workspace.CurrentCamera
	local function fit()
		if camera then
			local viewport = camera.ViewportSize
			scale.Scale = math.min(1, viewport.X * 0.94 / WIDTH, viewport.Y * 0.9 / HEIGHT)
		end
	end
	fit()
	if camera then
		self:Give(camera:GetPropertyChangedSignal("ViewportSize"):Connect(fit))
	end
	Create.Shadow(46, 0.3, 0).Parent = holder

	-- CanvasGroup: обрезка панели и маскота по скруглению
	local dialog = Create.New("CanvasGroup", {
		Name = "KeySystem",
		Size = UDim2.fromScale(1, 1),
		Theme = { BackgroundColor3 = "Window" },
		Parent = holder,
	}, {
		Create.Corner(Tokens.Radius.KeyWindow),
		Create.Stroke("Outline", Tokens.Alpha.Outline),
	})

	self:_buildPanel(dialog)
	self:_buildForm(dialog)

	-- сохранённый ключ подставляем в поле
	local saved = if config.SaveKey ~= false then readKey(self.File) else nil
	if saved then
		self.Box.Text = saved
	end
end

function KeySystem:_buildPanel(dialog: CanvasGroup)
	local config = self.Config
	local panel = Create.New("Frame", {
		Name = "Panel",
		Size = UDim2.new(0, PANEL, 1, 0),
		ClipsDescendants = true,
		Theme = { BackgroundColor3 = "SidebarDeep" },
		Parent = dialog,
	})
	Create.New("Frame", {
		BorderSizePixel = 0,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.new(0, 1, 1, 0),
		BackgroundTransparency = Tokens.Alpha.Divider,
		ZIndex = 5,
		Theme = { BackgroundColor3 = "Outline" },
		Parent = panel,
	})
	-- свечение сверху слева и снизу на всю ширину
	Create.Glow({
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(60, 0),
		Size = UDim2.fromOffset(420, 360),
		ImageTransparency = 0.62,
		Parent = panel,
	})
	Create.Glow({
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, 110),
		Size = UDim2.new(1.4, 0, 0, 260),
		ImageTransparency = 0.8,
		Parent = panel,
	})

	local content = Create.Frame({
		Size = UDim2.fromScale(1, 1),
		ZIndex = 2,
		Parent = panel,
	}, {
		Create.Padding(26),
		Create.List(Enum.FillDirection.Vertical, 10),
	})
	Icons.Image(config.Icon or "shield", 40, "Accent", { LayoutOrder = 1, Parent = content })
	Create.Text({
		Text = config.Headline or "One key,\nevery supported game.",
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true,
		TextSize = 24,
		FontFace = Tokens.Font(Tokens.Weight.Bold),
		LineHeight = 1.05,
		LayoutOrder = 2,
		Parent = content,
	}, {
		Create.Padding(8, 0, 0, 0),
	})
	Create.Text({
		Text = config.Note or "The key locks to this device. You can reset it from the Discord panel.",
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true,
		TextSize = Tokens.Text.Small,
		LineHeight = 1.2,
		LayoutOrder = 3,
		Theme = { TextColor3 = "TextMuted" },
		Parent = content,
	})

	-- подпись снизу слева, без фона
	Create.Text({
		Text = config.Footer or "Protected by SantiAuth",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 26, 1, -24),
		AutomaticSize = Enum.AutomaticSize.XY,
		TextSize = Tokens.Text.Caption,
		ZIndex = 4,
		Theme = { TextColor3 = "TextSoft" },
		Parent = panel,
	})

	-- маскот сидит спиной к правой границе панели
	if config.Mascot then
		-- тень на полу под маскотом: тёмный овал с мягкими краями
		Create.New("Frame", {
			Name = "Shadow",
			BorderSizePixel = 0,
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, 20, 1, 10),
			Size = UDim2.fromOffset(180, 32),
			ZIndex = 2,
			Theme = { BackgroundColor3 = "Shadow" },
			Parent = panel,
		}, {
			Create.Corner(Tokens.Radius.Pill),
			Create.Gradient({
				Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 1),
					NumberSequenceKeypoint.new(0.5, 0.3),
					NumberSequenceKeypoint.new(1, 1),
				}),
			}),
		})
		Create.New("ImageLabel", {
			Name = "Mascot",
			BackgroundTransparency = 1,
			Image = Icons.Get(config.Mascot) or "",
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, -2, 1, 4),
			Size = UDim2.fromOffset(200 * (config.MascotAspect or 307 / 460), 200),
			ScaleType = Enum.ScaleType.Fit,
			ZIndex = 3,
			Parent = panel,
		})
	end
end

function KeySystem:_buildForm(dialog: CanvasGroup)
	local config = self.Config
	local form = Create.Frame({
		Name = "Form",
		Position = UDim2.fromOffset(PANEL, 0),
		Size = UDim2.new(1, -PANEL, 1, 0),
		Parent = dialog,
	}, {
		Create.Padding(26, 28, 26, 28),
		Create.List(Enum.FillDirection.Vertical, 16),
	})

	local top = Create.Frame({ Size = UDim2.new(1, 0, 0, 32), LayoutOrder = 1, Parent = form }, {
		Create.List(Enum.FillDirection.Horizontal, 10, { VerticalAlignment = Enum.VerticalAlignment.Center }),
	})
	Create.Text({
		Text = config.Title or "Enter your key",
		Size = UDim2.fromScale(0, 1),
		TextSize = Tokens.Text.Heading,
		FontFace = Tokens.Font(Tokens.Weight.Bold),
		LayoutOrder = 1,
		Parent = top,
	}, {
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
	})
	local close = Buttons.Icon("x", 32, { LayoutOrder = 2, Parent = top })
	self:Give(close.Activated:Connect(function()
		self:_finish(nil)
	end))

	-- поле ключа
	local group = Create.Frame({
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = 2,
		Parent = form,
	}, {
		Create.List(Enum.FillDirection.Vertical, 8),
	})
	Create.Text({
		Text = "Key",
		Size = UDim2.new(1, 0, 0, 16),
		FontFace = Tokens.Font(Tokens.Weight.Medium),
		LayoutOrder = 1,
		Parent = group,
	})
	local field = Create.New("Frame", {
		Size = UDim2.new(1, 0, 0, 40),
		BackgroundTransparency = Tokens.Alpha.Field,
		LayoutOrder = 2,
		Theme = { BackgroundColor3 = "Field" },
		Parent = group,
	}, {
		Create.Corner(10),
		Create.Padding(0, 12, 0, 12),
		Create.List(Enum.FillDirection.Horizontal, 9, { VerticalAlignment = Enum.VerticalAlignment.Center }),
		Icons.Image("key-round", 15, "TextMuted", { LayoutOrder = 1 }),
	})
	self.FieldStroke = Create.Stroke("Outline", Tokens.Alpha.Outline)
	self.FieldStroke.Parent = field
	self.Box = Create.New("TextBox", {
		BackgroundTransparency = 1,
		Text = "",
		PlaceholderText = config.Placeholder or "Paste your key",
		ClearTextOnFocus = false,
		FontFace = Font.fromEnum(Enum.Font.Code),
		TextSize = Tokens.Text.Body,
		TextXAlignment = Enum.TextXAlignment.Left,
		Size = UDim2.fromScale(0, 1),
		LayoutOrder = 2,
		Theme = { TextColor3 = "Text", PlaceholderColor3 = "TextMuted" },
		Parent = field,
	}, {
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
	})
	self.Error = Create.Text({
		Text = "",
		Visible = false,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true,
		TextSize = Tokens.Text.Small,
		LayoutOrder = 3,
		Theme = { TextColor3 = "Danger" },
		Parent = group,
	})
	self:Give(self.Box.Focused:Connect(function()
		Theme.Rebind(self.FieldStroke, "Color", "Accent", Tokens.Motion.Hover)
		self.FieldStroke.Transparency = 0
	end))
	self:Give(self.Box.FocusLost:Connect(function(enter: boolean)
		Theme.Rebind(self.FieldStroke, "Color", if self.Error.Visible then "Danger" else "Outline", Tokens.Motion.Hover)
		self.FieldStroke.Transparency = if self.Error.Visible then 0 else Tokens.Alpha.Outline
		if enter then
			self:Submit()
		end
	end))

	-- «Remember this key»
	local remember = Create.New("TextButton", {
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 18),
		LayoutOrder = 3,
		Parent = form,
	}, {
		Create.List(Enum.FillDirection.Horizontal, 9, { VerticalAlignment = Enum.VerticalAlignment.Center }),
	})
	local check = Create.New("Frame", {
		Size = UDim2.fromOffset(18, 18),
		LayoutOrder = 1,
		Theme = { BackgroundColor3 = "Accent" },
		Parent = remember,
	}, {
		Create.Corner(Tokens.Radius.Small),
	})
	local checkStroke = Create.Stroke("Outline", 0.78, 1.5)
	checkStroke.Parent = check
	local mark = Icons.Image("check", 12, "Knob", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Parent = check,
	})
	Create.Text({
		Text = "Remember this key",
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromScale(0, 1),
		LayoutOrder = 2,
		Theme = { TextColor3 = "TextSoft" },
		Parent = remember,
	})
	local function paintRemember()
		check.BackgroundTransparency = if self.Remember then 0 else 1
		checkStroke.Transparency = if self.Remember then 1 else 0.78
		mark.ImageTransparency = if self.Remember then 0 else 1
	end
	paintRemember()
	self:Give(remember.Activated:Connect(function()
		self.Remember = not self.Remember
		paintRemember()
	end))

	-- Continue
	self.Continue = Buttons.Pill({ Title = "Continue", Variant = "Primary", Height = 38 }, {
		AutomaticSize = Enum.AutomaticSize.None,
		Size = UDim2.new(1, 0, 0, 38),
		LayoutOrder = 4,
		Parent = form,
	})
	self:Give(self.Continue.Activated:Connect(function()
		self:Submit()
	end))

	-- разделитель «Don’t have a key?»
	local divider = Create.Frame({ Size = UDim2.new(1, 0, 0, 16), LayoutOrder = 5, Parent = form }, {
		Create.List(Enum.FillDirection.Horizontal, 10, { VerticalAlignment = Enum.VerticalAlignment.Center }),
	})
	local function line(order: number)
		Create.New("Frame", {
			BorderSizePixel = 0,
			Size = UDim2.new(0, 0, 0, 1),
			BackgroundTransparency = 0.93,
			LayoutOrder = order,
			Theme = { BackgroundColor3 = "Outline" },
			Parent = divider,
		}, {
			Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
		})
	end
	line(1)
	Create.Text({
		Text = "Don’t have a key?",
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromScale(0, 1),
		TextSize = Tokens.Text.Small,
		LayoutOrder = 2,
		Theme = { TextColor3 = "TextMuted" },
		Parent = divider,
	})
	line(3)

	local links = Create.Frame({ Size = UDim2.new(1, 0, 0, 38), LayoutOrder = 6, Parent = form }, {
		Create.List(Enum.FillDirection.Horizontal, 8),
	})
	local notify = function(text: string)
		if self.Library then
			self.Library:Notify({ Title = text, Type = "Success", Duration = 3 })
		end
	end
	for index, spec in {
		{ Title = "Get key", Icon = "external-link", Target = config.GetKey },
		{ Title = "Discord", Icon = "message-circle", Target = config.Discord },
	} do
		if spec.Target then
			local button = Buttons.Pill({ Title = spec.Title, Icon = spec.Icon, Height = 38 }, {
				AutomaticSize = Enum.AutomaticSize.None,
				Size = UDim2.fromScale(0, 1),
				LayoutOrder = index,
				Parent = links,
			})
			Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill, Parent = button })
			self:Give(button.Activated:Connect(function()
				act(spec.Target, notify)
			end))
		end
	end
	if not config.GetKey and not config.Discord then
		divider.Visible = false
		links.Visible = false
	end
end

function KeySystem:SetError(message: string?)
	self.Error.Text = message or ""
	self.Error.Visible = message ~= nil
	Theme.Rebind(self.FieldStroke, "Color", if message then "Danger" else "Outline")
	self.FieldStroke.Transparency = if message then 0 else Tokens.Alpha.Outline
end

-- Проверить ключ: Validate может ждать ответа сервера.
function KeySystem:Submit()
	if self.Busy or self.Destroyed then
		return
	end
	local key = string.gsub(self.Box.Text, "%s", "")
	if key == "" then
		self:SetError("Paste your key first.")
		return
	end
	self.Busy = true
	local label = self.Continue:FindFirstChild("Label") :: TextLabel?
	if label then
		label.Text = "Checking…"
	end
	task.spawn(function()
		local ok, valid, message = true, true, nil
		if self.Config.Validate then
			ok, valid, message = pcall(self.Config.Validate, key)
		end
		if self.Destroyed then
			return
		end
		self.Busy = false
		if label then
			label.Text = "Continue"
		end
		if not ok then
			self:SetError("Couldn’t check the key. Try again.")
			warn("[SantiUI] KeySystem.Validate:", valid)
			return
		end
		if not valid then
			self:SetError(message or "This key is not valid.")
			return
		end
		if self.Config.SaveKey ~= false then
			writeKey(self.File, if self.Remember then key else nil)
		end
		self:_finish(key)
	end)
end

function KeySystem:_finish(key: string?)
	if self.Destroyed then
		return
	end
	self.Result = key
	self.Done = true
	self.Finished:Fire(key)
	self:Destroy()
end

function KeySystem:Close()
	self:_finish(nil)
end

-- Ждать ключ: строка — ключ принят, nil — окно закрыли.
function KeySystem:Wait(): string?
	if self.Done then
		return self.Result
	end
	return self.Finished:Wait()
end

return KeySystem

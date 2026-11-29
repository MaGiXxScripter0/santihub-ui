-- Уведомления: стопка справа снизу, новые снизу. Плашка с цветным кружком-иконкой,
-- заголовком, текстом, крестиком и полоской оставшегося времени.
-- Notify{ Title, Content, Type ("Success" | "Info" | "Warning" | "Error" | "Loading"), Icon,
--         Duration (5; 0 — пока не закроют), Buttons = { { Title, Variant, Callback } } }.
local Class = require("../core/Class")
local Component = require("../core/Component")
local Buttons = require("../core/Buttons")
local Create = require("../core/Create")
local Icons = require("../core/Icons")
local Services = require("../core/Services")
local Tokens = require("../core/Tokens")

local WIDTH = 320

local types = {
	Success = { icon = "check", token = "Success" },
	Info = { icon = "info", token = "Accent2" },
	Warning = { icon = "triangle-alert", token = "Warning" },
	Error = { icon = "x", token = "Danger" },
	Loading = { icon = "loader-circle", token = "TextSoft" },
}

-- Одно уведомление ---------------------------------------------------------

local Notification = Class.extend(Component, "Notification")

function Notification:init(holder: any, config: { [string]: any })
	Component.init(self)
	self.Holder = holder
	self.Config = config
	local style = types[config.Type or "Info"] or types.Info

	-- обёртка держит место в стопке, сама плашка выезжает справа
	local slot = Create.Frame({
		Name = "Notification",
		Size = UDim2.fromOffset(WIDTH, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = holder:_nextOrder(),
		Parent = holder.List,
	})
	self.Root = slot

	local toast = Create.New("Frame", {
		Name = "Toast",
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Position = UDim2.fromOffset(WIDTH + 40, 0),
		ClipsDescendants = true,
		Theme = { BackgroundColor3 = "Surface" },
		Parent = slot,
	}, {
		Create.Corner(Tokens.Radius.Toast),
		Create.Stroke("Outline", 0.95),
	})
	self.Toast = toast

	local body = Create.Frame({
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = toast,
	}, {
		Create.Padding(12, 32, 12, 12),
		Create.List(Enum.FillDirection.Horizontal, 10),
	})
	local dot = Create.New("Frame", {
		Name = "Dot",
		Size = UDim2.fromOffset(26, 26),
		BackgroundTransparency = 0.88,
		LayoutOrder = 1,
		Theme = { BackgroundColor3 = style.token },
		Parent = body,
	}, {
		Create.Corner(Tokens.Radius.Pill),
	})
	self.Icon = Icons.Image(config.Icon or style.icon, 14, style.token, {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Parent = dot,
	})

	local text = Create.Frame({
		Size = UDim2.fromScale(0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = 2,
		Parent = body,
	}, {
		Create.List(Enum.FillDirection.Vertical, 2),
		Create.New("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
	})
	self.TitleLabel = Create.Text({
		Text = config.Title or "",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true,
		FontFace = Tokens.Font(Tokens.Weight.Medium),
		LayoutOrder = 1,
		Parent = text,
	})
	self.ContentLabel = Create.Text({
		Text = config.Content or "",
		Visible = config.Content ~= nil and config.Content ~= "",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true,
		TextSize = Tokens.Text.Small,
		LineHeight = 1.1,
		LayoutOrder = 2,
		Theme = { TextColor3 = "TextMuted" },
		Parent = text,
	})
	if config.Buttons and #config.Buttons > 0 then
		local row = Create.Frame({
			Size = UDim2.new(1, 0, 0, 28),
			LayoutOrder = 3,
			Parent = text,
		}, {
			Create.List(Enum.FillDirection.Horizontal, 6),
			Create.Padding(6, 0, 0, 0),
		})
		for index, spec in config.Buttons do
			local button = Buttons.Pill({
				Title = spec.Title,
				Variant = spec.Variant,
				Height = 26,
				TextSize = Tokens.Text.Small,
			}, { LayoutOrder = index, Parent = row })
			local padding = button:FindFirstChildOfClass("UIPadding")
			if padding then
				padding.PaddingLeft = UDim.new(0, 12)
				padding.PaddingRight = UDim.new(0, 12)
			end
			button.Activated:Connect(function()
				if spec.Callback then
					task.spawn(spec.Callback)
				end
				self:Close()
			end)
		end
	end

	local close = Create.New("ImageButton", {
		Name = "Close",
		BackgroundTransparency = 1,
		Image = Icons.Get("x") or "",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -10, 0, 10),
		Size = UDim2.fromOffset(14, 14),
		ZIndex = 3,
		Theme = { ImageColor3 = "TextMuted" },
		Parent = toast,
	})
	self:Give(close.Activated:Connect(function()
		self:Close()
	end))

	-- полоска времени
	local duration = config.Duration or 5
	if duration > 0 then
		local bar = Create.New("Frame", {
			Name = "Timer",
			BorderSizePixel = 0,
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.fromScale(0, 1),
			Size = UDim2.new(1, 0, 0, 2),
			BackgroundTransparency = 0.82,
			ZIndex = 3,
			Theme = { BackgroundColor3 = "Outline" },
			Parent = toast,
		})
		Create.Tween(bar, { Size = UDim2.new(0, 0, 0, 2) }, TweenInfo.new(duration, Enum.EasingStyle.Linear))
		self:Give(task.delay(duration, function()
			self:Close()
		end))
	end

	-- крутится иконка загрузки
	if config.Type == "Loading" then
		self:Give(Services.RunService.Heartbeat:Connect(function(dt)
			self.Icon.Rotation = (self.Icon.Rotation + dt * 360) % 360
		end))
	end

	Create.Tween(toast, { Position = UDim2.fromOffset(0, 0) }, Tokens.Motion.Open)
end

function Notification:SetTitle(text: string)
	self.TitleLabel.Text = text
end

function Notification:SetContent(text: string)
	self.ContentLabel.Text = text
	self.ContentLabel.Visible = text ~= ""
end

function Notification:Close()
	if self.Closing or self.Destroyed then
		return
	end
	self.Closing = true
	local tween = Create.Tween(self.Toast, { Position = UDim2.fromOffset(WIDTH + 40, 0) }, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.In))
	tween.Completed:Once(function()
		self:Destroy()
	end)
end

-- Стопка уведомлений (одна на библиотеку) ------------------------------------

local Notifications = Class.extend(Component, "Notifications")
Notifications.Notification = Notification

function Notifications:init()
	Component.init(self)
	self._order = 0

	local gui = Create.New("ScreenGui", {
		Name = tostring(math.random(1e8, 1e9)),
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 1000,
	})
	gui.Parent = Services.GuiParent()
	self.Gui = gui
	self:Give(gui)

	self.List = Create.Frame({
		Name = "Notifications",
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -20, 1, -20),
		Size = UDim2.new(0, WIDTH, 1, -40),
		Parent = gui,
	}, {
		Create.List(Enum.FillDirection.Vertical, 10, { VerticalAlignment = Enum.VerticalAlignment.Bottom }),
	})
	local scale = Create.New("UIScale", { Parent = self.List })
	local camera = workspace.CurrentCamera
	local function fit()
		if camera then
			scale.Scale = math.clamp(camera.ViewportSize.X / 900, 0.7, 1)
		end
	end
	fit()
	if camera then
		self:Give(camera:GetPropertyChangedSignal("ViewportSize"):Connect(fit))
	end
end

function Notifications:_nextOrder(): number
	self._order += 1
	return self._order
end

function Notifications:Notify(config: { [string]: any })
	local notification = Notification.new(self, config)
	return notification
end

return Notifications

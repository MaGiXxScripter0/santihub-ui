-- Дизайн-токены, не зависящие от темы: размеры, радиусы, шрифты, прозрачности, движение.
local Tokens = {}

Tokens.FontFamily = "rbxasset://fonts/families/BuilderSans.json"

function Tokens.Font(weight: Enum.FontWeight?): Font
	return Font.new(Tokens.FontFamily, weight or Enum.FontWeight.Regular)
end

Tokens.Weight = {
	Regular = Enum.FontWeight.Regular,
	Medium = Enum.FontWeight.Medium,
	SemiBold = Enum.FontWeight.SemiBold,
	Bold = Enum.FontWeight.Bold,
}

-- размеры текста
Tokens.Text = {
	Caption = 11,
	Small = 12,
	Body = 13,
	Large = 14,
	Card = 15,
	Brand = 16,
	Dialog = 17,
	Heading = 20,
	Page = 24,
}

-- скругления
Tokens.Radius = {
	Small = 5,
	Key = 7,
	Field = 8,
	Option = 8,
	Row = 10,
	Toast = 13,
	Card = 16,
	Dialog = 18,
	Window = 20,
	KeyWindow = 22,
	Pill = 999,
}

-- прозрачности белого поверх тёмного фона
Tokens.Alpha = {
	Outline = 0.91, -- обводка окна, полей
	CardOutline = 0.93, -- обводка карточки
	Divider = 0.94, -- линии между строками
	Field = 0.97, -- фон поля / вторичной кнопки
	Hover = 0.96, -- подсветка строки при наведении
	Selected = 0.94, -- выбранный пункт меню
	Track = 0.9, -- дорожка слайдера
	TrackOff = 0.88, -- выключенный переключатель
	Glow = 0.8, -- синее свечение
	Shine = 0.95, -- белый блик сверху окна
	Overlay = 0.38, -- затемнение под диалогом
	Scrollbar = 0.85,
}

-- размеры
Tokens.Size = {
	Row = 40, -- минимальная высота строки элемента
	Field = 32,
	Control = 28, -- dropdown, поле слайдера
	Button = 34,
	IconButton = 32,
	Tab = 30,
	Toggle = Vector2.new(34, 20),
	Knob = 16,
	Checkbox = 18,
	Thumb = 14,
	Track = 4,
	Progress = 6,
	Icon = 15,
	Header = 52,
	StatusBar = 40,
	SidebarWidth = 212,
	CardPadding = 14,
	Gap = 12,
}

-- движение: короткое и спокойное, без пружин
Tokens.Motion = {
	Hover = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Switch = TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
	Open = TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
	Theme = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
}

-- 9-slice тень (размытый прямоугольник); подкрашенная — мягкое свечение
Tokens.ShadowImage = "rbxassetid://8992230677"
Tokens.ShadowSlice = Rect.new(99, 99, 99, 99)

return Tokens

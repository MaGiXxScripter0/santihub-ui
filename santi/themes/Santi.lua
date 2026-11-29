-- Тема по умолчанию: стиль SantiAuth (почти чёрная палитра, синий акцент).
-- Ключи — роли цвета, а не места: компоненты берут цвет только через Theme.
return {
	Name = "Santi",

	-- поверхности
	Window = Color3.fromHex("#0f1012"), -- фон окна
	Sidebar = Color3.fromHex("#0c0c0e"), -- боковая панель (вид Sidebar)
	SidebarDeep = Color3.fromHex("#09090b"), -- левая панель экрана ключа
	Card = Color3.fromHex("#111113"), -- карточки-секции
	Surface = Color3.fromHex("#18181c"), -- уведомления, меню, диалоги, клавиши
	SurfaceHigh = Color3.fromHex("#26272c"), -- тултипы, выбранный сегмент
	Field = Color3.fromHex("#ffffff"), -- поля ввода (с прозрачностью из Tokens)
	Outline = Color3.fromHex("#ffffff"), -- обводки и разделители (с прозрачностью)
	Overlay = Color3.fromHex("#000000"), -- затемнение под диалогом
	Shadow = Color3.fromHex("#000000"),

	-- текст и иконки
	Text = Color3.fromHex("#f5f6f7"),
	TextSoft = Color3.fromHex("#c9ccd2"),
	TextMuted = Color3.fromHex("#8b8f97"),
	TextDisabled = Color3.fromHex("#5f636b"),
	Icon = Color3.fromHex("#a3a7ae"),

	-- акценты
	Accent = Color3.fromHex("#3360ff"), -- переключатели, фокус, свечение
	AccentText = Color3.fromHex("#8fa8ff"), -- подсветка совпадений, теги
	Accent2 = Color3.fromHex("#5ec8ff"), -- слайдеры, прогресс
	Success = Color3.fromHex("#3fd49a"),
	Warning = Color3.fromHex("#f2b84b"),
	Danger = Color3.fromHex("#ff7a7a"),
	DangerText = Color3.fromHex("#1a0b0b"),

	-- вкладки и кнопки
	TabActive = Color3.fromHex("#ededef"), -- пилюля активной вкладки (Compact)
	TabActiveText = Color3.fromHex("#0b0c0e"),
	NavActive = Color3.fromHex("#18181c"), -- активный пункт бокового меню (Sidebar)
	Primary = Color3.fromHex("#ffffff"), -- главная кнопка: градиент Primary → PrimaryEnd
	PrimaryEnd = Color3.fromHex("#e4e4e7"),
	PrimaryText = Color3.fromHex("#0a0a0b"),
	Knob = Color3.fromHex("#ffffff"), -- ручка переключателя и слайдера
}

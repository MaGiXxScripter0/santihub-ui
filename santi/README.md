# SantiUI

Своя UI-библиотека SantiHub для Roblox. Написана с нуля на классах, по макету в стиле SantiAuth
(холст «SantiHub — оболочка хаба»). Публичный API повторяет WindUI там, где им пользуется хаб,
поэтому `lib/WindUI.luau` переключается на неё малой правкой.

## Подключение

Через лоадер — см. [README репозитория](../README.md#подключение):

```lua
local UI = loadstring(game:HttpGet("https://raw.githubusercontent.com/MaGiXxScripter0/santihub-ui/main/loader.lua"))()
```

## Сборка

```bash
bash build/release.sh        # всё, что публикует CI (santi, min, demo, windui, loader, version.json)
bash build/santi.sh          # dist/santi.lua       — библиотека (return UI)
bash build/santi.sh demo     # dist/santi-demo.lua  — демо со всеми элементами
bash build/santi.sh release  # dist/santi.min.lua   — без комментариев и типов
```

Нужен darklua 0.17+ (`aftman.toml`). Иконки lucide вшиты в сборку (`icons/Lucide.lua`), по сети при старте
ничего не качается.

## Устройство

Каждый компонент — класс в своём файле. Наследование — `Class.extend(Base, "Name")`, конструктор
`Name.new(...)` вызывает `:init(...)`, родителя зовут явно: `Base.init(self, ...)`.

```
Object
└─ Component            core/Component.lua — Maid, Root, Destroy один раз, сигнал Destroying
   ├─ Window            window/Window.lua — ScreenGui, рамка, масштаб, клавиша, вкладки, поиск
   ├─ Layout            window/layouts/Layout.lua — «хром» окна
   │  ├─ Compact        вкладки-пилюли сверху, строка состояния (вариант B)
   │  └─ Sidebar        боковое меню, плашка пользователя, маскот (вариант A)
   ├─ Container         window/Container.lua — фабрики элементов (Toggle, Slider, …)
   │  ├─ Tab            страница, раскладка карточек в 2 колонки, пустое состояние
   │  └─ Section        карточка (Box) или заголовок группы, сворачивается
   ├─ Element           elements/Element.lua — строка: текст слева, контрол справа/снизу,
   │  │                 разделитель, блокировка, подсветка из поиска, подсказка
   │  ├─ Toggle (+ Checkbox), Slider, Dropdown, Input (+ Textarea), Button,
   │  └─ Paragraph, Keybind, Colorpicker, ProgressBar, Divider, Code
   ├─ OpenButton        кнопка открытия скрытого окна (телефоны)
   └─ оверлеи           overlays/: Menu, ColorDialog, Dialog, Search, Tooltip,
                        Notifications, Popup, KeySystem
```

Ядро (`core/`): `Class`, `Signal`, `Maid`, `Services` (cloneref, gethui), `Tokens` (размеры, радиусы,
шрифт Builder Sans, движение), `Theme` (цвета по ролям, привязка свойств, смена темы с анимацией),
`Create` (фабрика инстансов), `Icons`, `Buttons` (пилюли Primary/Secondary/Accent/Danger), `Draggable`.

Цвета компоненты берут только через тему: `Theme = { BackgroundColor3 = "Card" }` в `Create.New`.
Своя тема — `UI:AddTheme{ Name = "…", Accent = Color3… }`, недостающие ключи берутся из `themes/Santi.lua`.

## API

```lua
local UI = require("./santi/Init")

local window = UI:CreateWindow({
	Title = "SantiHub", Author = "Silent Killer", Version = "v0.4.1", Icon = "shield",
	Layout = "Sidebar",               -- или "Compact"
	Size = UDim2.fromOffset(820, 548),
	ToggleKey = Enum.KeyCode.RightShift,
	User = { Name = "Player", Status = "Premium", Detail = "30d left" }, -- Sidebar
	Mascot = "rbxassetid://…",        -- Sidebar: маскот фоном справа снизу
	KeySystem = { Validate = function(key) return true end, GetKey = "https://…" },
	Resizable = true,                 -- тянуть за правый/нижний край и угол (по умолчанию true)
	MinSize = Vector2.new(480, 340),  -- по умолчанию у вида: Compact 480×340, Sidebar 600×380
	Maximizable = true,               -- кнопка «на весь экран» и двойной клик по шапке
	Maximized = false,                -- открыть сразу развёрнутым
})

local farm = window:Section({ Title = "Main" }):Tab({ Title = "Farm", Icon = "zap", Desc = "…" })
local card = farm:Section({ Title = "Auto farm", Side = "Left" })   -- Side: Left | Right | Wide
local toggle = card:Toggle({ Title = "Auto farm", Desc = "…", Value = true, Callback = print })
toggle:Set(false)                  -- :Set(value, fireCallback = true)
card:Slider({ Title = "Walk speed", Value = { Min = 16, Max = 60, Default = 24 }, Step = 1 })
card:Dropdown({ Title = "Profile", Values = { "Loose", "Normal" }, Value = "Normal" })
card:Input({ Title = "Webhook", Placeholder = "https://…", Callback = print })
card:Keybind({ Title = "Aim key", Value = "Q", Callback = function() end })
card:Colorpicker({ Title = "ESP color", Default = Color3.new(1, 0, 0), Transparency = 0 })
card:Button({ Title = "Rejoin", Icon = "refresh-cw", Callback = function() end })
card:Paragraph({ Title = "…", Desc = "…", Tags = { "New" }, Buttons = { { Title = "OK", Variant = "Primary" } } })

UI:Notify({ Title = "Saved", Content = "…", Type = "Success" })     -- Success | Info | Warning | Error | Loading
window:Dialog({ Title = "…", Content = "…", Buttons = { { Title = "OK", Variant = "Primary" } } })
window:SetStatus("Connected")      -- Compact: строка состояния
window:SetUser({ Name = "…" })     -- Sidebar: плашка пользователя
window:Close() / :Open() / :Toggle() / :Destroy();  window.Closed, window.Destroyed
window:SetMaximized(true) / :ToggleMaximize();  window.Maximized, window.MaximizeChanged:Connect(fn)
window:SetSize(UDim2.fromOffset(700, 480));  window.Resized:Connect(function(size: Vector2) end)
```

Окно и движение:

- эффекты (блик, свечение) — векторные `UIGradient` со скруглением окна; `CanvasGroup` только у маскота
  и на время появления/скрытия окна (иначе текст и иконки рендерятся в текстуру и «мылятся»);
- появление — проявление + всплытие + масштаб с лёгким отскоком, скрытие — обратное;
- разворот на весь экран — плавный, скругления уходят в 0, тень гаснет; следит за размером экрана;
- ресайз: карточки сами перестраиваются в 1 или 2 колонки по ширине;
- бегунок вкладок (Compact) переезжает под активную вкладку, страница въезжает со стороны вкладки;
- секции сворачиваются по высоте, переключатель «вздувается», галочка выпрыгивает, меню всплывает,
  кнопки отвечают на нажатие. Тайминги — `core/Tokens.lua`, `Tokens.Motion`.

Общее у всех элементов: `:SetTitle`, `:SetDesc`, `:Lock(reason)`, `:Unlock()`, `:SetVisible`, `:Destroy()`,
`Tooltip = "…"` в конфиге. Как в WindUI, `Dropdown` вызывает колбэк при создании (`FireOnCreate = false` — нет).

## Новый элемент

1. `elements/MyThing.lua`: `local MyThing = Class.extend(Element, "MyThing")`, в `Build()` вызвать
   `self:BuildRow{ … }` и положить контрол в `self.Slot`; колбэк — `self:Fire(value)`.
2. Добавить в `elements/Registry.lua` — у Tab и Section появится метод `:MyThing{…}`.
3. Не называть поля Tab/Section именами из Registry — они перекроют фабрики.

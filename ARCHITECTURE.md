# WindUI — архитектура проекта

> Документ описывает исходники WindUI **v1.6.66** (`package.json`) в том виде, в каком они лежат в `ui-lib/` репозитория santihub (ветка `ui/windui-fork`).
> Цель — дать карту проекта для создания собственной UI-библиотеки на базе WindUI: где живёт логика, где живёт внешний вид, и что нельзя ломать.

---

## 1. Общая картина

WindUI — UI-библиотека для Roblox-скриптов (exploit/script-hub окружение + Roblox Studio). Исходники пишутся модульно на Luau, затем **darklua** собирает их в один файл `dist/main.lua`, который пользователь грузит через `loadstring(game:HttpGet(...))()`.

```
src/  ──(darklua bundle, require_mode=path)──►  dist/main.lua  ──►  loadstring(...)()
```

Ключевые архитектурные идеи:

| Идея | Где реализована |
|---|---|
| Фабрика инстансов `New(Class, Props, Children)` с дефолтными свойствами | `src/modules/Creator.lua` → `Creator.New` |
| Темизация через «теги»: свойство инстанса привязывается к **ключу темы**, а не к цвету | `Creator.AddThemeObject`, `ThemeTag = { ImageColor3 = "ElementBackground" }` |
| Цепочка разрешения ключей темы: тема → `Fallbacks` → тема `Dark` | `Creator.GetThemeProperty`, `src/themes/Fallbacks.lua` |
| Скруглённые формы — не `UICorner`, а 9-slice картинки (squircle, glass, outline) | `src/modules/DynamicShape.lua` → `Creator.NewRoundFrame` |
| Иконки — спрайтшиты (lucide, solar, craft, geist, sfsymbols) | git-сабмодуль `src/Icons` (`Main-v2.lua`) |
| Элементы подключаются к любому контейнеру одним загрузчиком | `src/elements/Init.lua` → `Load(...)` |
| Единый «каркас» карточки элемента (заголовок, описание, иконка, теги, lock, hover, highlight) | `src/components/window/Element.lua` |
| Сохранение состояния элементов по `Flag` | `src/config/Init.lua` |
| Глобальный арбитраж ввода (drag/slider/resize не конфликтуют) | `WindUI.CurrentInput` + GUID у каждого перетаскиваемого объекта |

---

## 2. Дерево файлов

```
ui-lib/
├─ src/                       ← ИСХОДНИКИ БИБЛИОТЕКИ
│  ├─ Init.lua                ← точка входа, публичный объект WindUI
│  ├─ Icons/                  ← git submodule (Footagesus/Icons) — СЕЙЧАС ПУСТОЙ, см. §10
│  ├─ modules/
│  │  ├─ Creator.lua          ← ядро: New, Tween, темы, шрифт, локализация, drag, Image, утилиты цвета
│  │  ├─ DynamicShape.lua     ← 9-slice формы (Squircle/Circle/Glass/Outline...) + авто-подбор формы
│  │  ├─ Icons.lua            ← Studio-вариант модуля иконок (через RemoteFunction GetIcons)
│  │  ├─ Highlighter.lua      ← подсветка синтаксиса Luau для Code
│  │  └─ Localization.lua     ← конфиг локализации (prefix "loc:")
│  ├─ themes/
│  │  ├─ Init.lua             ← встроенные темы (Dark, Light, Rose, Plant, Red, Indigo, Sky, Violet,
│  │  │                          Amber, Emerald, Midnight, Crimson, Monokai Pro, Cotton Candy, Mellowsi, Rainbow)
│  │  └─ Fallbacks.lua        ← семантические ключи по умолчанию (TabBackground → "Hover" → "Text" ...)
│  ├─ components/
│  │  ├─ window/
│  │  │  ├─ Init.lua          ← Window: каркас окна, топбар, сайдбар, resize, fullscreen, dialog, open/close
│  │  │  ├─ Tab.lua           ← вкладка сайдбара + контейнер страницы, SelectTab
│  │  │  ├─ Section.lua       ← раскрывающаяся секция в сайдбаре (группа вкладок)
│  │  │  ├─ Element.lua       ← общий каркас карточки элемента
│  │  │  ├─ Dialog.lua        ← базовый модальный контейнер (используют Window:Dialog, Popup, KeySystem, Colorpicker)
│  │  │  └─ Openbutton.lua    ← плавающая кнопка открытия окна (мобильные)
│  │  ├─ ui/                  ← ВИЗУАЛЬНЫЕ ПРИМИТИВЫ (переиспользуемые «контролы»)
│  │  │  ├─ Button.lua        ← кнопка (Primary / Secondary / White) — диалоги, Paragraph, Input
│  │  │  ├─ Toggle.lua        ← переключатель (+ «стеклянная» анимация спрайтшитом, drag-анимация)
│  │  │  ├─ Checkbox.lua      ← чекбокс
│  │  │  ├─ Input.lua         ← поле ввода / textarea
│  │  │  ├─ Label.lua         ← «плашка» с текстом и иконкой (Keybind, Dropdown, поиск)
│  │  │  ├─ Dropdown.lua      ← выпадающее меню (список, мультивыбор, поиск, позиционирование)
│  │  │  ├─ Tag.lua           ← бейдж/тег (в топбаре и в карточках)
│  │  │  ├─ Tooltip.lua       ← тултип со стрелкой
│  │  │  ├─ ScrollSlider.lua  ← кастомный скроллбар
│  │  │  └─ Code.lua          ← блок кода с подсветкой и копированием
│  │  ├─ search/Init.lua      ← модальный поиск по вкладкам/элементам
│  │  ├─ popup/Init.lua       ← WindUI:Popup (стартовый модал)
│  │  ├─ Notification.lua     ← тосты (стек снизу справа, таймер, кнопки)
│  │  └─ KeySystem.lua        ← экран ключа (ввод, сервисы, сохранение)
│  ├─ elements/               ← ПУБЛИЧНЫЕ ЭЛЕМЕНТЫ (Tab:Button, Tab:Toggle, ...)
│  │  ├─ Init.lua             ← реестр + загрузчик Load()
│  │  ├─ Button, Toggle, Slider, ProgressBar, Keybind, Input, Dropdown, Colorpicker,
│  │  │  Code, Paragraph, Section, Divider, Space, Image, Group, HStack, VStack, Viewport, (Video — отключён)
│  ├─ config/Init.lua         ← ConfigManager (Save/Load JSON, Parser по __type)
│  ├─ utils/
│  │  ├─ Acrylic/             ← «акрил»-размытие (DepthOfField + стеклянная деталь в 3D)
│  │  └─ services/            ← провайдеры ключей: Platoboost, PandaDevelopment, Luarmor, JunkieDevelopment
│  └─ server/                 ← только для Studio/Rojo: раздача иконок, Discord/PR хелперы
├─ build/
│  ├─ build.sh                ← сборка: package.lua + header + darklua
│  ├─ darklua.config.json     ← прод: минификация/переименование
│  ├─ darklua.dev.config.json ← dev: только бандлинг
│  ├─ header.lua              ← ASCII-шапка сборки
│  └─ package.lua             ← автоген: package.json как строка (версия)
├─ dist/main.lua              ← готовый бандл (~40k строк)
├─ main.lua / main.client.lua / main_example.lua / Example.lua   ← демо и тестовые скрипты
├─ tests/                     ← 200Elements.lua (нагрузочный), ProgressBar.lua
├─ default.project.json       ← Rojo-проект для Studio
├─ aftman.toml                ← rojo 7.3.0, darklua 0.17.1, lune 0.7.6
└─ .github/workflows/         ← CI сборки и релизов
```

---

## 3. Поток инициализации

```mermaid
flowchart TD
    A[require src/Init.lua] --> B[Creator подключается; Icons.SetIconsType lucide]
    B --> C[Создание ScreenGui: WindUI, WindUI/Notifications, /Dropdowns, /Tooltips + protectgui]
    C --> D[Creator.Init: Fallbacks, UIScale, DynamicShape.Init]
    D --> E[Notification.Init holder]
    E --> F[Themes = themes/Init; SetTheme Dark; SetLanguage]
    F --> G[WindUI:CreateWindow Config]
    G --> H{KeySystem?}
    H -- да --> I[KeySystem.new → ждём валидный ключ]
    H -- нет --> J[components/window/Init]
    I --> J
    J --> K[каркас окна, топбар, сайдбар, OpenButton, AutoScale]
    K --> L[TabModule.Init; Window:Tab / Window:Section]
    L --> M[Tab → ElementsModule.Load → Tab:Button/Toggle/...]
    M --> N[elements/X:New → components/window/Element + components/ui/*]
```

### Иерархия ScreenGui

```
WindUI (ScreenGui, DisplayOrder -99999)
 ├─ Window/      ← главное окно (Window.UIElements.Main)
 ├─ KeySystem/
 ├─ Popups/
 └─ ToolTips/
WindUI/Notifications (ScreenGui)
WindUI/Dropdowns     (ScreenGui)  ← меню dropdown рендерятся поверх окна
WindUI/Tooltips      (ScreenGui)
```

### Иерархия окна (важно: на эти **имена** ссылается логика)

```
Window.UIElements.Main  (Frame, AnchorPoint .5/.5, UIScale = WindUI.UIScaleObj)
 ├─ AcrylicPaint.Frame?          ← если Acrylic
 ├─ Blur                         ← тень (ImageLabel 9-slice, ThemeTag WindowShadow)
 ├─ Background                   ← NewRoundFrame Squircle (WindowBackground)
 │   ├─ BGImage (Image/VideoFrame)?
 │   ├─ BottomDragFrame (+ .Frame TextButton)   ← «полоска» перетаскивания снизу
 │   └─ ResizeHandle (+ ImageLabel)
 ├─ UICorner
 ├─ FullScreenIcon / FullScreenBlur  ← оверлеи (resize, открытый поиск)
 └─ Main (Frame, Visible=false до Open)
     ├─ SideBarContainer
     │   ├─ Content                      ← держатель скроллбара
     │   ├─ SideBar (ScrollingFrame) → Frame (UIListLayout) ← сюда вставляются Tab/Section
     │   └─ SearchLabel?                 ← кнопка поиска
     ├─ MainBar
     │   ├─ Background (PanelBackground) ← «панель» под контентом
     │   └─ ContainerFrameCanvas[i]      ← страницы вкладок
     ├─ UserIcon?                         ← блок пользователя снизу сайдбара
     └─ Topbar
         ├─ Left  → [WindowIcon], Title → (Title, Author)
         ├─ Center (CanvasGroup) → Holder (ScrollingFrame)  ← Window:Tag
         └─ Right → кнопки (Minimize / Fullscreen / Close / кастомные)
```

---

## 4. Ядро: `Creator.lua`

`Creator` — синглтон, на который опираются **все** модули. Его функции делятся на группы:

| Группа | API | Тип |
|---|---|---|
| Фабрика | `New(class, props, children)`, `DefaultProperties` | визуал + инфраструктура |
| Формы | `NewRoundFrame(radius, type, props, children, isButton)` → `(ImageLabel, Wrapper{SetRadius, SetType})` | **визуал** |
| Анимации | `Tween(obj, time, props, style, dir)` | **визуал** |
| Темы | `SetTheme`, `UpdateTheme`, `AddThemeObject`, `SetThemeTag` (твин к ключу), `GetThemeProperty`, `OnThemeChange`, `AddColor` (производный цвет) | **визуал (движок)** |
| Шрифт | `Font` (id), `AddFontObject`, `UpdateFont` | **визуал** |
| Иконки/картинки | `Icon(name)`, `AddIcons`, `Image(img, name, corner, folder, type, isThemeTag, themed, tagName)` (lucide / rbxassetid / http → файл → getcustomasset) | визуал + IO |
| Цвет-утилиты | `Color3ToHSB`, `GetPerceivedBrightness`, `GetTextColorForHSB` (авто-контраст текста), `GetAverageColor`, `Gradient` | визуал |
| Формы групп | `GetElementPosition(elements, index, isHStack)` → `Squircle` / `Squircle-TL-TR` / `Square` / `Squircle-BL-BR` (склейка карточек в NewElements-режиме) | визуал |
| Сигналы | `AddSignal`, `DisconnectAll` | логика |
| Безопасные колбэки | `SafeCallback(fn, ...)` (pcall + Debug-нотификация) | логика |
| Локализация | `SetLanguage`, `UpdateLang`, `ChangeTranslationKey`; `New()` ловит `Text = "loc:KEY"` | логика |
| Drag | `Drag(mainFrame, dragFrames, ondrag)` → `{Set}` | логика (+ микро-твин) |
| Прочее | `SanitizeFilename`, `GenerateUniqueID`, `Request` | логика |

### Как работает темизация

1. Модуль создаёт инстанс: `New("TextLabel", { ThemeTag = { TextColor3 = "ElementTitle" } })`.
2. `Creator.Objects[obj] = { Object, Properties }` — реестр всех «темизированных» объектов.
3. `GetThemeProperty(key, theme)`:
   - значение в теме → если это строка без `#`, это **ссылка** на другой ключ (рекурсия);
   - функция (`Creator:AddColor(...)`) → вычисляется от темы;
   - таблица `{Color, Transparency}` → на объект вешается `UIGradient` с именем `LibraryGradient`;
   - иначе → `Fallbacks[key]` → тема `Dark`.
4. `SetTheme` перекрашивает все объекты реестра; `SetThemeTag(obj, tag, dur)` — **анимированная** смена тега (используется для hover/selected у Tab, Toggle).

Это главный рычаг кастомизации: **цвета и прозрачности уже вынесены в ключи**, но **размеры, радиусы, отступы, шрифтовые размеры, длительности анимаций и id ассетов — нет** (захардкожены в каждом файле).

### `DynamicShape.lua`

Каталог 9-slice ассетов (`Shapes`): `Circle*`, `SquircleH*`, `SquircleV*`, `Squircle*`, `Squircle-TL-TR`, `Squircle-BL-BR`, `SquircleH-TL-TR`, `SquircleH-BL-BR`, `Square`; суффиксы `Outline` / `Glass`. На `AbsoluteSize` форма автоматически переключается между H/V/обычной/Circle в зависимости от пропорций и радиуса. Алиасы: `Glass-0.7/1/1.4 → SquircleGlass`, `Squircle-Outline → SquircleOutline`. Неизвестный тип → `Circle`.

---

## 5. Слой элементов

### Загрузчик `elements/Init.lua`

`Load(tbl, Container, Elements, Window, WindUI, OnCreate, ElementsModule, UIScale, Tab)` добавляет в `tbl` методы `tbl:Button(cfg)`, `tbl:Toggle(cfg)` и т.д. Вызывается для **Tab**, **Section (элемент)**, **Group**, **HStack**, **VStack** — поэтому элементы вкладываются друг в друга.

На каждом вызове загрузчик:
1. дополняет `config` служебными полями: `Tab, ParentType, ParentTable, Index, GlobalIndex, Parent, Window, WindUI, UIScale, ElementsModule`;
2. вызывает `module:New(config)` → `(__type, content)`;
3. регистрирует `Flag` в `Window.CurrentConfig` (или в `PendingFlags`, применяя `PendingConfigData`);
4. ищет в `content` поле, имя которого **оканчивается на `Frame`** (`ButtonFrame`, `ToggleFrame`, …) — это экземпляр `components/window/Element` — и пробрасывает в `content` методы `SetTitle / SetDesc / SetImage / SetThumbnail / Highlight / Destroy`, а также `content.ElementFrame`;
5. кладёт элемент в `Window.AllElements`, `tbl.Elements`, `Tab.Elements`;
6. при `NewElements = true` пересчитывает формы соседних карточек (`UpdateAllElementShapes`).

> **Контракт:** элемент должен возвращать `__type` (на нём держится `ConfigManager.Parser`) и хранить каркас в поле `*Frame`.

### Каркас `components/window/Element.lua`

Общий для Button, Toggle, Slider, ProgressBar, Keybind, Input, Dropdown, Colorpicker, Paragraph. Создаёт:

- `Main` — фон карточки (NewRoundFrame Squircle; `ElementBackground` или `Text@0.93` в старом режиме; `Color` — цветная карточка с авто-контрастом текста);
- `Container → TitleFrame → [ImageFrame] + TitleFrame → [Tags ScrollingFrame, Space, Title, Desc]`;
- `ThumbnailFrame` (картинка сверху);
- оверлеи `Locked` (чёрный 0.25 + замок + «Locked»), `Hover` + `HoverOutline` (градиент, следящий за мышью), `Highlight` + `HighlightOutline` (бегущий блик при поиске);
- методы `SetTitle, SetDesc, SetImage, SetThumbnail, Colorize, Lock, Unlock, Highlight, Destroy, UpdateShape`.

Параметры размеров приходят из `Window.ElementConfig` (`UIPadding` 13/10, `UICorner` 16/23) и `Size` = Small/Default/Large.

### Элементы: что за что отвечает

| Элемент (`Tab:X`) | Файл логики | Визуальные зависимости | Публичное API (кроме общих) |
|---|---|---|---|
| Paragraph | `elements/Paragraph.lua` | Element, ui/Button | — |
| Button | `elements/Button.lua` | Element, `Creator.Image` (иконка справа) | `Lock, Unlock` |
| Toggle (`Type="Toggle"/"Checkbox"`) | `elements/Toggle.lua` | Element, **ui/Toggle**, **ui/Checkbox** | `Set(v, isCallback, isAnim)`, `Lock, Unlock` |
| Slider | `elements/Slider.lua` (логика + разметка трека/ползунка внутри) | Element, ui/Tooltip | `Set, SetMin, SetMax, Lock, Unlock` |
| ProgressBar | `elements/ProgressBar.lua` (логика + разметка внутри) | Element | `Set, Get, GetPercentage, SetRange, SetMin, SetMax` |
| Keybind | `elements/Keybind.lua` | Element, ui/Label | `Set, Lock, Unlock` |
| Input (`Type="Input"/"Textarea"`) | `elements/Input.lua` | Element, **ui/Input**, ui/Button | `Set, SetPlaceholder, Lock, Unlock` |
| Dropdown | `elements/Dropdown.lua` (обёртка) | Element, ui/Label, ui/Input, **ui/Dropdown** (меню: `Display, Refresh, Select, LockValues, Open, Close`) | `Refresh, Select, Open, Close, Lock, Unlock` |
| Colorpicker | `elements/Colorpicker.lua` (диалог HSV + превью) | Element, Dialog, ui/Button, ui/Input | `Update, Set, Lock, Unlock` |
| Code | `elements/Code.lua` | **ui/Code**, Highlighter | `SetCode, Set, Destroy` |
| Section (в контенте) | `elements/Section.lua` | собственная разметка (Box/Border/иконка/шеврон), Load внутрь | `SetTitle, SetDesc, SetIcon, Open, Close, Destroy` + все элементы |
| Divider / Space | `elements/Divider.lua`, `Space.lua` | простые Frame | — |
| Image | `elements/Image.lua` | `Creator.Image` + AspectRatio | `Destroy` |
| Group / HStack / VStack | `elements/Group.lua`, `HStack.lua`, `VStack.lua` | раскладка (UIListLayout + распределение ширины) | все элементы |
| Viewport | `elements/Viewport.lua` | NewRoundFrame + ViewportFrame, вращение/зум | `SetObject, SetHeight, Focus, SetCamera, SetInteractive` |
| Video | `elements/Video.lua` | VideoFrame (в реестре **закомментирован**) | — |

---

## 6. Окно, вкладки, оверлеи

| Компонент | Файл | Логика | Визуал |
|---|---|---|---|
| Window | `components/window/Init.lua` (2223 строки) | конфиг, папки, ConfigManager, Open/Close/Destroy/Toggle, ToggleKey, fullscreen, resize, drag, AutoScale, Lock/Unlock all, Dialog-кнопки overflow, поиск, DisableTopbarButtons | каркас, фон (image/video/http/gradient), тень, топбар (`Default` / `Mac`), сайдбар, панель, user-блок, drag-полоска, resize-иконка, анимации открытия |
| Tab | `components/window/Tab.lua` | индекс, выбор, Locked, Desc-тултип, ScrollToTheElement, Lock/Unlock/GetLocked, CustomEmptyPage, загрузка элементов | кнопка вкладки (фон/обводка/иконка/IconShape), заголовок страницы (ShowTabTitle), анимация смены (AnchorPoint 0.05→0) |
| Section (сайдбар) | `components/window/Section.lua` | Open/Close, вложенные Tab | заголовок + шеврон, анимация высоты |
| Dialog | `components/window/Dialog.lua` | Open/Close | затемнение, тень, контейнер (`<Type>Background` ключи) |
| OpenButton | `components/window/Openbutton.lua` | видимость, OnlyMobile, Draggable, Edit | обводка-градиент, иконка, заголовок, скругление |
| Search | `components/search/Init.lua` | индекс вкладок/элементов, ContainsText, переход к элементу | модальное окно, результаты |
| Popup | `components/popup/Init.lua` | кнопки, закрытие | Dialog + иконка/thumbnail |
| Notification | `components/Notification.lua` | стек, Duration, Close, SetLower | карточка, полоса таймера, слайд справа |
| KeySystem | `components/KeySystem.lua` | ввод/проверка/сохранение ключа, сервисы, KeyValidator | диалог, thumbnail, список сервисов |
| Acrylic | `utils/Acrylic/*` | включение/выключение, DepthOfField | 3D-пластина за окном |

---

## 7. Публичный API (контракт, который нужно сохранить)

### `WindUI`
`CreateWindow, Notify, SetNotificationLower, Popup, SetTheme, AddTheme, GetThemes, GetCurrentTheme, OnThemeChange, SetFont, Gradient, Localization, SetLanguage, ToggleAcrylic, GetTransparency, GetWindowSize, SetParent, GenerateGUID`; поля `Themes, Creator, Services, TransparencyValue, UIScale, Version, Window`.

### `CreateWindow(Config)` — ключи
`Title, Author, Icon, IconSize, IconThemed, IconRadius, Folder, Theme, Size, MinSize, MaxSize, Resizable, Transparent, Acrylic, Background, BackgroundImageTransparency, ShadowTransparency, Radius, ElementsRadius, SideBarWidth, HideSearchBar, ScrollBarEnabled, NewElements, HidePanelBackground, AutoScale, IgnoreAlerts, ToggleKey, TopBarButtonIconSize, Topbar{Height, ButtonsType="Default"|"Mac"}, User{Enabled, Anonymous, Callback}, OpenButton{...}, KeySystem{...}`.

> `Debug` не читается из `Config`: `Creator.SafeCallback` смотрит на `WindUI.Window.Debug`, который нужно выставить вручную (`Window.Debug = true`).

### `Window`
`Tab, Section, SelectTab, Divider, Dialog, Tag, Open, Close, Toggle, Destroy, OnOpen, OnClose, OnDestroy, SetTitle, SetAuthor, SetSize, SetIconSize, SetToggleKey, SetBackgroundImage, SetBackgroundImageTransparency, SetBackgroundTransparency, ToggleTransparency, ToggleFullscreen, SetToTheCenter, SetUIScale, GetUIScale, SetPanelBackground, IsResizable, LockAll, UnlockAll, GetLocked, GetUnlocked, EditOpenButton, DisableTopbarButtons, CreateTopbarButton, Topbar:Button, SetCurrentConfig, User:Enable/Disable/SetAnonymous`; поля `ConfigManager, UIElements, AllElements, CurrentTab`.

### `Tab` / `Section` / `Group` / `HStack` / `VStack`
Все элементы из §5 + `Tab:Select, ScrollToTheElement, LockAll, UnlockAll, GetLocked, GetUnlocked`.

### `ConfigManager`
`Init, SetPath, CreateConfig/Config(name, autoload)` → `{SetAsCurrent, Register, Set, Get, SetAutoLoad, Save, Load, Delete, GetData}`; `GetAutoLoadConfigs, DeleteConfig, AllConfigs, GetConfig`. Парсеры по `__type` в `config/Init.lua`.

### Темы
Любая тема — таблица с `Name` и любыми ключами из темы/`Fallbacks.lua`. Значение: `Color3`, `"#hex"`, число (прозрачность), имя другого ключа, функция `(theme) -> value`, таблица градиента `WindUI:Gradient(...)`.

---

## 8. Разделение: визуал vs логика (по файлам)

Легенда: **V** — преимущественно визуал, **L** — преимущественно логика, **M** — смешано в одной функции.

| Файл | Класс | Комментарий |
|---|---|---|
| `src/Init.lua` | L | API, ScreenGui, KeySystem-флоу. Визуальное — только `DisplayOrder`, имена GUI |
| `modules/Creator.lua` | L + движок V | Движок тем/форм/твинов — инфраструктура визуала, сам дизайн не задаёт (кроме `Font`, `Colors`, `DefaultProperties`) |
| `modules/DynamicShape.lua` | **V** | Каталог ассетов форм — главный кандидат на замену стиля |
| `themes/Init.lua`, `themes/Fallbacks.lua` | **V** | Палитры и семантические ключи |
| `modules/Icons.lua`, `src/Icons/*` | V (ассеты) | Набор иконок |
| `modules/Highlighter.lua` | M | Токенизатор (L) + цвета подсветки (V) |
| `modules/Localization.lua` | L | |
| `config/Init.lua` | L | |
| `utils/services/*` | L | |
| `utils/Acrylic/*` | V (эффект) | |
| `components/window/Init.lua` | **M** | Самый смешанный файл: разметка + resize/drag/fullscreen/open/close в одном замыкании |
| `components/window/Tab.lua` | M | Разметка кнопки и страницы + выбор вкладки |
| `components/window/Section.lua` | M | |
| `components/window/Element.lua` | **V** (+ Lock/Highlight) | Каркас карточки — центральная точка редизайна элементов |
| `components/window/Dialog.lua` | V | |
| `components/window/Openbutton.lua` | M | |
| `components/ui/*.lua` | **V** (+ локальная анимация/ввод в Toggle, Dropdown, ScrollSlider) | Визуальные примитивы |
| `components/Notification.lua`, `popup/`, `search/`, `KeySystem.lua` | M | |
| `elements/Button, Toggle, Keybind, Input, Dropdown, Paragraph, Code` | **L** (тонкие обёртки) | Визуал делегирован в Element + ui/* |
| `elements/Slider, ProgressBar, Colorpicker, Section, Viewport` | **M** | Разметка строится прямо в элементе |
| `elements/Group, HStack, VStack, Divider, Space, Image` | L/раскладка | |

### Где захардкожен визуал (не в теме)

- **Радиусы/отступы окна:** `Window.Radius=16`, `UIPadding=14`, `Gap=5`, `SideBarWidth=200`, `Topbar.Height=52`, `DragFrameSize=160`, формулы вида `Window.UICorner - Window.UIPadding/2`.
- **Элементы:** `ElementConfig.UIPadding 13/10`, `UICorner 16/23`, `Tab.Gap 6/1`, отступы контейнера `20/10`.
- **Типографика:** `TextSize` 13–20 разбросан по ~40 местам; `FontWeight` выбирается локально; шрифт по умолчанию `rbxassetid://12187365364`.
- **Анимации:** длительности 0.04–0.9 c и `EasingStyle` (Quint/Back/Exponential) прямо в вызовах `Tween`.
- **Ассеты:** тень `rbxassetid://8992230677`, resize-иконка `120997033468887`, стеклянный спрайтшит Toggle `77297718671545/92258969882244`, стрелка тултипа `105854070513330`, палитра Colorpicker `4155801252`, логотип Luau `132464694294269`, формы в `DynamicShape`.
- **Литеральные цвета, обходящие тему:** чёрный оверлей Locked, `Button` вариант `White`, цвета Mac-кнопок (`#F4695F`, `#F4C948`, `#60C762`), белая drag-полоска, `Tooltip = #4C4C4C`, `Creator.Colors` (Red/Orange/Green/Blue/White/Grey для `Color`-карточек).
- **Прозрачности состояний:** hover `0.93/0.95/0.9`, selected `0.93`, обводки `0.75` — часть вынесена в ключи (`TabBackgroundHoverTransparency`, …), часть — литералы.

---

## 9. Адаптивность и стабильность (что именно нужно сохранить)

| Механизм | Где | Суть |
|---|---|---|
| AutoScale | `window/Init.lua` блок `do ... end` перед ToggleKey | `UIScale = clamp(min((vp-80)/size), 0.3, 1)` |
| Все расчёты делятся на `UIScale` | Topbar, Dialog-кнопки, DynamicShape, Element tags | `AbsoluteSize / Config.WindUI.UIScale` |
| Min/Max размер и resize ×2 от центра | `startResizing`, `InputChanged` | AnchorPoint окна = 0.5/0.5 |
| Fullscreen | `ToggleFullscreen`, `SetSize`, подписка на `ScreenGui.AbsoluteSize` | |
| Mobile vs PC | `Window.IsPC` (TouchEnabled/KeyboardEnabled) | OpenButton на мобильных, ToggleKey на ПК |
| Арбитраж ввода | `WindUI.CurrentInput` + GUID у Drag, Resize, Slider, Toggle, Viewport | исключает одновременный drag окна и слайдера |
| Мульти-тач | `Creator.Drag` хранит `activeInput` | фикс #79 |
| Слайдер блокирует скролл вкладки | `ScrollingFrameParent.ScrollingEnabled = false` | |
| Dialog-кнопки | `CheckButtonsOverflow` | переход в вертикальную раскладку при нехватке ширины |
| Dropdown позиционирование | `ui/Dropdown.lua UpdatePosition` | меню в отдельном ScreenGui, следует за элементом |
| SafeCallback | все колбэки пользователя | ошибка пользователя не роняет UI |
| Squircle авто-подбор | `DynamicShape` | корректные углы при любом соотношении сторон |

---

## 10. Сборка и окружение

- **Инструменты:** `aftman install` → rojo 7.3.0, darklua 0.17.1, lune 0.7.6; Node для `build.sh` (чтение `package.json`).
- **Команды:** `npm run build` (прод, `src/Init.lua` → `dist/main.lua`), `npm run dev` (dev-бандл из `main.lua` или `$INPUT_FILE`), `npm run live-build` (http-сервер :8642 + watch).
- **Иконки:** папки `src/Icons` в `ui-lib/` пока нет: в оригинале это git-сабмодуль, в santihub его положим обычными файлами. Без него `require("../Icons/Main-v2")` в `Creator.lua` не соберётся. Источник: `https://github.com/Footagesus/Icons`.
- **Studio:** `default.project.json` монтирует `src/` в `ReplicatedStorage.WindUI`, `src/server` в `ServerScriptService`, `main.client.lua` как клиентский скрипт.
- `build/package.lua` генерируется — не редактировать руками.

---

## 11. Найденные проблемы и особенности (учесть при форке)

1. **`Window.AllElements[config.Index] = content`** (`elements/Init.lua`) — ключ берётся из локального индекса контейнера, а не из `GlobalIndex`: элементы разных вкладок перезаписывают друг друга, `Window:LockAll()/GetLocked()` видят не все элементы.
2. **`Creator.DisconnectAll`** удаляет из массива во время обхода `next` — часть соединений не отключается.
3. Форма **`"Shadow-sm"`** (используется в `ui/Button.lua`) отсутствует в `DynamicShape.Shapes` → тихо подменяется на `Circle`.
4. Ключ темы **`PlaceholderText`** (`ui/Input.lua`) не определён ни в темах, ни в `Fallbacks` → `PlaceholderColor3` не темизируется.
5. `if Window.Topbar == {} then` — всегда `false` (сравнение таблиц по ссылке).
6. Глобальные функции `createAuthor`, `onDoubleClick`, `UpdatePosition` (без `local`) — утечка в глобальную область.
7. `warn("..." .. identifyexecutor() or "Studio" .. ...)` в `Creator.Image` — приоритет операторов, при отсутствии `identifyexecutor` будет ошибка.
8. `Element.lua` содержит локальные копии `Color3ToHSB/GetTextColorForHSB`, дублирующие `Creator`.
9. Логика часто адресует инстансы **по именам в иерархии** (`Main.Main.Topbar.Left.Title`, `ToggleFrame.Frame.Bar.Highlight.Glass`, `SliderIcon.Frame.Thumb`, `Container.TitleFrame.TitleFrame.ScrollingFrame`). Любой редизайн, меняющий имена/вложенность, обязан обновить эти пути — это главный источник регрессий.
10. Пользовательские скрипты могут обращаться к `Window.UIElements.*` и `Element.ElementFrame` напрямую — это неформальная часть API.

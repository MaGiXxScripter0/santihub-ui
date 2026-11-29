# План кастомизации: собственная UI-библиотека на базе WindUI

> Основа: [ARCHITECTURE.md](ARCHITECTURE.md). Исходный код на этом этапе **не изменён**.
> Цель: новый визуальный стиль при сохранении функционала, публичного API, стабильности и адаптивности.
> **Выбрано направление B «Compact»** (стиль santiauth.com) — подробности в [DESIGN_SPEC.md](DESIGN_SPEC.md).

---

## 0. Принципы

1. **API заморожен.** Все методы и ключи конфигов из ARCHITECTURE.md §7 работают как раньше. Новое добавляем только опциональными ключами.
2. **Логику не трогаем вместе с визуалом.** Сначала разделяем слои (без изменений внешнего вида), потом меняем стиль. Так любую регрессию можно отнести к одному из двух шагов.
3. **Один источник правды для стиля.** Цвета уже живут в темах; размеры, радиусы, шрифты, тайминги и ассеты переезжают в **токены**.
4. **Пути к инстансам — тоже контракт.** Логика обращается к инстансам по именам (`Main.Main.Topbar.Left`, `ToggleFrame.Frame.Bar…`). Меняем их только вместе с обращениями, а лучше заменяем на явные ссылки в `UIElements`.
5. **Каждый шаг проверяется** на демо-скрипте (`main.lua`) и нагрузочном тесте (`tests/200Elements.lua`) в Studio, на ПК и на мобильном.

---

## 1. Целевая структура (новые файлы)

```
src/
├─ style/                         ← НОВОЕ: весь «дизайн» в одном месте
│  ├─ Tokens.lua                  ← радиусы, отступы, размеры, типографика, тайминги, easing
│  ├─ Assets.lua                  ← все rbxassetid (тень, resize, glass-спрайты, стрелки, формы)
│  ├─ Motion.lua                  ← пресеты анимаций: Motion.Hover(obj), Motion.Press(obj), Motion.Open(...)
│  └─ Skin.lua                    ← активный «скин»: Tokens + Assets + Motion + Shapes, SetSkin()
├─ skins/                         ← НОВОЕ: строители разметки (только визуал)
│  ├─ Window.lua                  ← BuildFrame, BuildTopbar, BuildSidebar, BuildPanel, BuildUserBlock
│  ├─ TopbarButton.lua
│  ├─ Tab.lua                     ← BuildTabButton, BuildPage, ApplyTabState(tab, "idle"|"hover"|"active"|"locked")
│  ├─ Element.lua                 ← BuildCard, ApplyCardState, BuildLockOverlay, BuildHighlight
│  ├─ Toggle.lua / Checkbox.lua / Slider.lua / ProgressBar.lua / Input.lua / Button.lua / Label.lua ...
│  └─ Notification.lua / Dialog.lua / Tooltip.lua / Dropdown.lua / Search.lua / OpenButton.lua
├─ themes/                        ← остаются; добавляются ключи нового стиля и свои темы
└─ (остальное без изменений: elements/ и components/ становятся «логикой», вызывающей skins/)
```

Схема зависимостей после рефакторинга:

```
elements/*  ──►  components/*  (логика, ввод, состояние)
                     │  вызывают
                     ▼
                 skins/*   (разметка + визуальные состояния)
                     │  читают
                     ▼
         style/Tokens · style/Assets · style/Motion · themes/*  ──►  Creator (New, NewRoundFrame, ThemeTag, Tween)
```

Правило: в `skins/*` нет `Callback`, `Flag`, `UserInputService`; в `components/*`/`elements/*` нет литеральных чисел размеров, `rbxassetid`, `Color3.new`, `TextSize`.

---

## 2. Токены (черновик `style/Tokens.lua`)

Значения по умолчанию = текущие значения WindUI, чтобы фаза 1 не меняла внешний вид.

```lua
return {
    Window = {
        Radius = 16, Padding = 14, Gap = 5,
        SidebarWidth = 200, TopbarHeight = 52,
        MinSize = Vector2.new(560, 350), MaxSize = Vector2.new(850, 560),
        DefaultSize = UDim2.fromOffset(580, 460),
        DragBarWidth = 160, ShadowSpread = 100,
    },
    Element = {
        Padding = 13, PaddingNew = 10, Radius = 16, RadiusNew = 23,
        Gap = 6, GapNew = 1, ContentPadding = 20, ContentPaddingNoPanel = 10,
        SizeDelta = { Small = -4, Default = 0, Large = 4 },
        IconSize = 30, ThumbnailSize = 80,
    },
    Control = {
        ToggleHeight = 24, ToggleWidth = 24 * 1.7, ToggleWidthNew = 52,
        SliderTrack = 4, SliderWidth = 130, InputHeight = 42, ButtonRadius = 10,
    },
    Text = {
        Font = "rbxassetid://12187365364",
        Title = { Size = 17, Weight = Enum.FontWeight.SemiBold },
        Desc  = { Size = 15, Weight = Enum.FontWeight.Medium, Transparency = 0.3 },
        WindowTitle = { Size = 16, Weight = Enum.FontWeight.SemiBold },
        WindowAuthor = { Size = 13, Weight = Enum.FontWeight.Medium, Transparency = 0.35 },
        Tab = { Size = 15, Weight = Enum.FontWeight.Medium },
        DialogTitle = { Size = 20 }, DialogContent = { Size = 18 },
    },
    Motion = {
        Fast = 0.08, Normal = 0.15, Slow = 0.35, Open = 0.8, Close = 0.9,
        Ease = Enum.EasingStyle.Quint, EaseBounce = Enum.EasingStyle.Back,
    },
    State = { Hover = 0.93, Press = 0.9, Disabled = 0.7, LockedOverlay = 0.25 },
}
```

Расширение API (опционально, обратно совместимо):
- `WindUI:SetSkin(skinTable)` / `WindUI:GetSkin()` — подмена токенов/ассетов до `CreateWindow`.
- `CreateWindow({ Skin = "MySkin", ... })`.
- Существующие ключи (`Radius`, `ElementsRadius`, `SideBarWidth`, `Topbar.Height`, `Size`, `MinSize`, `MaxSize`) продолжают работать и **переопределяют** токены.

---

## 3. Фазы работ

### Фаза 0 — Подготовка (без изменений кода библиотеки)
- [x] Ветка `ui/windui-fork` в santihub, первый коммит = оригинальный WindUI 1.6.66 в `ui-lib/` (точка отката).
- [x] Иконки (`Footagesus/Icons`, коммит `46d30c1`) лежат в `src/Icons` обычными файлами.
- [x] darklua 0.17.1; `bash build/build.sh build` повторяет оригинальный `dist/main.lua` байт в байт (кроме даты в шапке).
- [ ] Снять **эталонные скриншоты** в Studio: окно (Default и Mac-топбар), каждая тема, каждый элемент, `NewElements` on/off, мобильный вид, диалог, нотификация, поиск, dropdown, colorpicker, key system.
- [ ] Ребрендинг: имя библиотеки, `package.json` (`name`, `repository`, `author`), `build/header.lua`, имена ScreenGui (`"WindUI"` → своё), папка `WindUI/` для ассетов. **Внимание:** смена папки ломает сохранённые конфиги пользователей — предусмотреть миграцию или оставить путь.
- [ ] Сохранить лицензию MIT и упоминание оригинального автора (требование MIT).

### Фаза 1 — Разделение слоёв (визуально 1:1)
Порядок — от фундамента к листьям, каждый пункт — отдельный коммит с проверкой по скриншотам.

1. **`style/Tokens.lua`, `style/Assets.lua`, `style/Motion.lua`** со значениями по умолчанию. Подключить через `Creator` (`Creator.Skin`).
2. **`Creator`**: `Font` читается из токенов; `Creator.Tween` без изменений; добавить `Creator.Text(kind, props)` — фабрика `TextLabel` по токену типографики.
3. **`DynamicShape`**: ассеты форм → `Assets.Shapes`; добавить недостающую `Shadow-sm`.
4. **`components/window/Element.lua` → `skins/Element.lua`**: вынести `BuildCard / BuildLockOverlay / BuildHover / BuildHighlight / ApplyShape`; в `components/window/Element.lua` оставить методы (`SetTitle`, `Lock`, `Highlight`, `UpdateShape`). Это сразу меняет вид ~10 элементов.
5. **`components/ui/*`** (Toggle, Checkbox, Button, Input, Label, Tag, Tooltip, ScrollSlider, Dropdown, Code): вынести разметку и «визуальные состояния» (`ApplyState(on/off/hover/press/locked)`); ввод, drag, позиционирование меню остаются в компоненте.
6. **Элементы со встроенной разметкой** — `elements/Slider`, `ProgressBar`, `Colorpicker`, `Section`, `Viewport`: разметку трека/ползунка/палитры/рамки → `skins/*`. Логика `Set/SetMin/SetMax`, расчёт `delta`, ввод — остаются.
7. **`components/window/Tab.lua`**: `skins/Tab.lua` (`BuildTabButton`, `BuildPage`, `ApplyTabState`). `TabModule:SelectTab` вызывает `ApplyTabState`, а не перечисляет `SetThemeTag` вручную.
8. **`components/window/Init.lua`** (самый крупный): разрезать на `skins/Window.lua` (каркас, фон, тень, топбар, сайдбар, user-блок, drag-полоска, resize-иконка) и логику (open/close/fullscreen/resize/drag/autoscale/API). Заменить обращения по путям `Window.UIElements.Main.Main.Topbar.*` на явные поля `Window.UIElements.Topbar`, `.TopbarLeft`, `.TopbarCenter`, `.TopbarRight` (старые имена инстансов сохранить для совместимости с пользовательскими скриптами).
9. Оверлеи: `Dialog`, `Notification`, `Popup`, `Search`, `KeySystem`, `OpenButton` → `skins/*`.
10. Литеральные цвета (Locked-оверлей, Mac-кнопки, `White`-кнопка, drag-полоса, `Tooltip`) → новые ключи темы в `Fallbacks.lua` (`LockedOverlay`, `TopbarClose`, `TopbarMinimize`, `TopbarMaximize`, `DragBar`, `ButtonWhite`…), значения по умолчанию = текущие.

**Критерий готовности фазы 1:** скриншоты совпадают с эталоном; `grep` по `components/` и `elements/` не находит `rbxassetid`, `TextSize =`, литералов радиусов/отступов (кроме проброса токенов).

### Фаза 2 — Новый визуальный язык
Делается почти целиком в `style/*`, `skins/*`, `themes/*`.

1. **Дизайн-концепт** (до кода): мудборд, сетка (рекомендую шаг 4 px), шкала радиусов, шкала типографики, состояния (idle/hover/press/focus/disabled/locked/selected), поведение анимаций. Зафиксировать как таблицу токенов.
2. **Палитры**: базовые `Dark`/`Light` своего стиля + 3–5 акцентных тем. Сохранить **все ключи** из `Fallbacks.lua` (на них ссылаются пользовательские темы). Проверить контраст текста (≥ 4.5:1 для основного текста).
3. **Формы и ассеты**: решить — оставить squircle-9slice WindUI или перейти на свои ассеты/`UICorner` + `UIStroke`.
   - Свои 9-slice ассеты → загрузить на свой аккаунт, прописать в `Assets.Shapes` (сохранив имена типов `Squircle`, `SquircleOutline`, `Squircle-TL-TR` …, т.к. на них завязан `GetElementPosition`).
   - `UICorner`/`UIStroke` → проще и без внешних ассетов, но теряется авто-squircle и glass. Можно сделать режимом скина.
4. **Окно**: топбар (новая раскладка кнопок, свои иконки), сайдбар (индикатор активной вкладки, например полоса/«пилюля» с твином позиции), панель контента, тень/обводка, анимация открытия/закрытия (сохранить тайминг-контракт: `Main.Visible=false` по завершении `Close` через 0.4 c — от этого зависит OpenButton).
5. **Карточка элемента**: фон, обводка, hover, press, locked-оверлей, highlight при поиске, склейка карточек (`NewElements`).
6. **Контролы**: Toggle (заменить glass-спрайтшит или оставить как опцию), Checkbox, Slider (трек, заливка, ползунок, тултип), Input (focus-состояние), Button (варианты Primary/Secondary/White + опционально новые `Ghost`/`Danger` — только добавлением), Dropdown (меню, выбранный пункт, мультивыбор), Keybind, Colorpicker, ProgressBar, Tag, Tooltip, ScrollSlider.
7. **Оверлеи**: Dialog, Popup, Notification (позиция, полоса времени, иконки), Search, KeySystem, OpenButton.
8. **Иконки**: по умолчанию `lucide` (`Icons.SetIconsType`). Можно поменять набор по умолчанию или добавить свой пак через `Creator.AddIcons(pack, data)` — API уже есть.
9. **Шрифт**: свой `Font` в токенах; `WindUI:SetFont` должен продолжать работать.

### Фаза 3 — Стабилизация и выпуск
- [ ] Исправить найденные баги (ARCHITECTURE.md §11): `AllElements` по `GlobalIndex`, `DisconnectAll`, `PlaceholderText`, `identifyexecutor`, глобальные функции. Каждый фикс — отдельный коммит, т.к. это изменение поведения.
- [ ] Регресс-прогон: все примеры из `main.lua`, `tests/200Elements.lua` (производительность: время создания, отсутствие лагов при hover), смена тем «на лету», `SetUIScale`, resize, fullscreen, мобильный drag/тач, ConfigManager save/load всех типов, локализация `loc:`, KeySystem со всеми сервисами, Acrylic.
- [ ] Обновить `README.md`, `changelog.md`, примеры; собрать `dist/main.lua`; настроить `.github/workflows` под свой репозиторий.

---

## 4. Карта: компонент → где менять визуал

| Что меняем визуально | Сейчас (фаза 0) | После фазы 1 |
|---|---|---|
| Цвета всего | `themes/Init.lua`, `themes/Fallbacks.lua` | то же + новые ключи |
| Формы/скругления | `modules/DynamicShape.lua`, радиусы в каждом файле | `style/Assets.lua` + `style/Tokens.lua` |
| Шрифт и размеры текста | `Creator.Font` + `TextSize` в ~40 местах | `style/Tokens.lua → Text` |
| Анимации | `Tween(...)` с литералами везде | `style/Motion.lua` |
| Окно, топбар, сайдбар, тень, фон | `components/window/Init.lua` | `skins/Window.lua`, `skins/TopbarButton.lua` |
| Вкладка в сайдбаре, страница | `components/window/Tab.lua` | `skins/Tab.lua` |
| Секция сайдбара | `components/window/Section.lua` | `skins/SidebarSection.lua` |
| Карточка элемента (все элементы) | `components/window/Element.lua` | `skins/Element.lua` |
| Toggle / Checkbox | `components/ui/Toggle.lua`, `Checkbox.lua` | `skins/Toggle.lua`, `skins/Checkbox.lua` |
| Slider | `elements/Slider.lua` (разметка внутри) | `skins/Slider.lua` |
| ProgressBar | `elements/ProgressBar.lua` | `skins/ProgressBar.lua` |
| Button (в диалогах/Paragraph) | `components/ui/Button.lua` | `skins/Button.lua` |
| Input / Textarea | `components/ui/Input.lua` | `skins/Input.lua` |
| Keybind, поле Dropdown, кнопка поиска | `components/ui/Label.lua` | `skins/Label.lua` |
| Меню Dropdown | `components/ui/Dropdown.lua` | `skins/Dropdown.lua` |
| Colorpicker | `elements/Colorpicker.lua` | `skins/Colorpicker.lua` |
| Code | `components/ui/Code.lua`, `modules/Highlighter.lua` (цвета) | `skins/Code.lua`, цвета подсветки → тема |
| Section в контенте | `elements/Section.lua` | `skins/ContentSection.lua` |
| Divider / Space / Image / Viewport | `elements/*.lua` | `skins/*.lua` (мелкие) |
| Tag / Tooltip / ScrollSlider | `components/ui/*.lua` | `skins/*.lua` |
| Dialog / Popup | `components/window/Dialog.lua`, `popup/Init.lua` | `skins/Dialog.lua` |
| Notification | `components/Notification.lua` | `skins/Notification.lua` |
| Search | `components/search/Init.lua` | `skins/Search.lua` |
| KeySystem | `components/KeySystem.lua` | `skins/KeySystem.lua` |
| OpenButton | `components/window/Openbutton.lua` | `skins/OpenButton.lua` |
| Acrylic | `utils/Acrylic/*` | без изменений (опция) |

---

## 5. Что нельзя сломать (чек-лист контракта)

- [ ] Сигнатуры и возвращаемые значения всех методов из ARCHITECTURE.md §7.
- [ ] `__type` элементов и формат JSON в `config/Init.lua` (старые конфиги пользователей должны загружаться).
- [ ] Поле `*Frame` в объекте элемента (на нём держится проброс `SetTitle/SetDesc/Highlight/Destroy` и `ElementFrame`).
- [ ] `WindUI.CurrentInput`-арбитраж и GUID-ы у Drag/Resize/Slider/Toggle/Viewport.
- [ ] Все деления на `UIScale`; AutoScale; Min/MaxSize; fullscreen-подписка на `ScreenGui.AbsoluteSize`.
- [ ] `ThemeTag`-регистрация для каждого нового инстанса с цветом (иначе он не перекрасится при `SetTheme`).
- [ ] `Text = "loc:KEY"` — создавать текст через `Creator.New`, чтобы работала локализация.
- [ ] `FontFace` — через `Creator.New`, чтобы работал `WindUI:SetFont`.
- [ ] `Creator.AddSignal` для всех подписок (иначе `Window:Destroy` не отключит их).
- [ ] Отдельные ScreenGui для Dropdown/Tooltip/Notification и `ProtectGui`.
- [ ] Поведение на мобильных: OpenButton, тач-drag, отсутствие ToggleKey.
- [ ] Имена инстансов, на которые могут ссылаться пользовательские скрипты (`Window.UIElements.Main`, `.Main.Main`, `.SideBar`, `.MainBar`).

---

## 6. Риски

| Риск | Митигация |
|---|---|
| Поломка путей к инстансам при смене иерархии | Фаза 1 заменяет пути на явные поля `UIElements`; поиск по `\.Main\.Main\.|\.Frame\.Bar|TitleFrame\.TitleFrame` после каждого шага |
| Сторонние ассеты WindUI (rbxassetid автора) могут быть удалены/модерированы | Перезалить нужные ассеты на свой аккаунт, все id — только в `style/Assets.lua` |
| Иконки грузятся HTTP с репозитория автора (`Footagesus/Icons`) | Форкнуть Icons или встроить нужные спрайтшиты; указать свои URL |
| Производительность (много 9-slice ImageLabel + сигналов на `AbsoluteSize`) | Тест `200Elements.lua`; не добавлять per-frame обработчики в скины |
| Конфликт с обновлениями апстрима WindUI | Держать ветку `upstream`; визуальный слой изолирован, поэтому мердж логики проще |
| Изменение пути `WindUI/` для файлов ломает сохранённые ключи/конфиги | Оставить путь или сделать одноразовую миграцию |

---

## 7. Рекомендуемый порядок старта

1. Фаза 0 полностью (git, сабмодуль, сборка, эталонные скриншоты).
2. Фаза 1, пункты 1–4 (токены + карточка элемента) — даёт наибольший охват при минимальном риске.
3. Утвердить дизайн-концепт (фаза 2.1) параллельно с остатком фазы 1.
4. Фаза 2 по компонентам в порядке видимости: окно → вкладки → карточка → Toggle/Slider/Button/Input → Dropdown → оверлеи.

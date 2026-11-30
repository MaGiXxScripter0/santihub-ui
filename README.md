# SantiHub UI

UI-библиотеки SantiHub для Roblox-скриптов:

- **SantiUI** (`santi/`) — своя библиотека на классах, API как у WindUI. Подробно — [santi/README.md](santi/README.md).
- **WindUI fork** (`src/`) — форк [WindUI](https://github.com/Footagesus/WindUI) 1.6.66, с которого всё началось.

[![Build](https://github.com/MaGiXxScripter0/santihub-ui/actions/workflows/build.yml/badge.svg)](https://github.com/MaGiXxScripter0/santihub-ui/actions/workflows/build.yml)

## Подключение

```lua
local LOADER = "https://raw.githubusercontent.com/MaGiXxScripter0/santihub-ui/main/loader.lua"
local UI = loadstring(game:HttpGet(LOADER))()

local window = UI:CreateWindow({ Title = "SantiHub", Author = "Silent Killer", Layout = "Sidebar" })
window:Section({ Title = "Main" }):Tab({ Title = "Farm", Icon = "zap" })
	:Section({ Title = "Auto farm" })
	:Toggle({ Title = "Enabled", Callback = print })
```

Опции лоадера передаются аргументом:

```lua
loadstring(game:HttpGet(LOADER))({ Channel = "dev" })      -- сборка последнего коммита в main
loadstring(game:HttpGet(LOADER))({ Version = "0.1.0" })    -- конкретный релиз
loadstring(game:HttpGet(LOADER))({ Build = "windui" })     -- форк WindUI
```

| Опция | Значения | По умолчанию |
|---|---|---|
| `Channel` | `"stable"` — последний релиз, `"dev"` — последний коммит в main | `"stable"` |
| `Version` | `"0.1.0"` — конкретный релиз (важнее `Channel`) | — |
| `Build` | `"santi"`, `"santi.min"`, `"santi-demo"`, `"windui"` | `"santi"` |
| `Cache` | `false` — не сохранять сборку в workspace экзекутора | `true` |
| `Reload` | `true` — скачать заново, даже если уже скачано в этой сессии | `false` |
| `Silent` | `true` — без предупреждений в консоли | `false` |

Что делает лоадер:

- повторяет запрос до 3 раз, отсеивает ответы, которые не компилируются (404, страницы ошибок);
- хранит сборку в `workspace/santihub-ui/`: если на сервере тот же коммит (`version.json`), не качает заново,
  а без сети берёт сохранённую; закреплённую `Version` после первой загрузки всегда берёт с диска;
- в сессии кэширует текст, а не объект — каждый вызов даёт свежую библиотеку (повторный запуск после `Destroy()` работает);
- канал `stable`, пока нет ни одного релиза, берёт сборку из main и пишет об этом предупреждение;
- кладёт в библиотеку `UI.Loader = { Build, Channel, Version, Commit, From }`.

Прямые ссылки на файлы, без лоадера:

- релиз: `https://github.com/MaGiXxScripter0/santihub-ui/releases/latest/download/santi.lua`
- main: `https://raw.githubusercontent.com/MaGiXxScripter0/santihub-ui/dist/santi.lua` (CDN отстаёт до 5 минут)

## CI/CD

`.github/workflows/build.yml`:

| Событие | Что происходит |
|---|---|
| PR, ручной запуск | сборка + `luau-compile` всех файлов, артефакт `santiui-<sha>` на 14 дней |
| пуш в `main` | то же + перезапись ветки `dist` (канал `dev`) |
| тег `v*` | то же + GitHub Release с файлами (канал `stable`); тег с дефисом — пре-релиз |

Выпустить релиз:

1. Поднять `SantiUI.Version` в `santi/Init.lua` (например, `"0.2.0"`), закоммитить в main.
2. `git tag v0.2.0 && git push origin v0.2.0` — CI проверит, что тег совпадает с версией, соберёт и опубликует.

В каждой сборке: `santi.lua`, `santi.min.lua`, `santi-demo.lua`, `windui.lua`, `loader.lua`,
`version.json` (версия, канал, коммит, дата, размеры и sha256 файлов).

## Локальная сборка

```bash
bash build/release.sh        # всё, что публикует CI, в dist/
bash build/santi.sh          # только dist/santi.lua
bash build/santi.sh demo     # dist/santi-demo.lua — демо со всеми элементами
bash build/build.sh build    # форк WindUI → dist/main.lua
```

Нужны [darklua](https://github.com/seaofvoices/darklua) 0.18, Node.js; для проверки — `luau-compile` из [Luau](https://github.com/luau-lang/luau).

## Лицензия

MIT, см. [LICENSE](LICENSE). Основано на WindUI by Footagesus.

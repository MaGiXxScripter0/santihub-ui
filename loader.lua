--[[
	SantiUI loader — скачивает собранную библиотеку из GitHub и возвращает её.

	local LOADER = "https://raw.githubusercontent.com/MaGiXxScripter0/santihub-ui/main/loader.lua"
	local UI = loadstring(game:HttpGet(LOADER))()                          -- последний релиз
	local UI = loadstring(game:HttpGet(LOADER))({ Channel = "dev" })       -- последний коммит в main
	local UI = loadstring(game:HttpGet(LOADER))({ Version = "0.1.0" })     -- конкретный релиз
	local WindUI = loadstring(game:HttpGet(LOADER))({ Build = "windui" })  -- форк WindUI

	Опции (все необязательны):
		Channel  "stable" — последний релиз (по умолчанию; пока релизов нет — сборка из main)
		         "dev"    — сборка последнего коммита в main (ветка dist, CDN отстаёт до 5 минут)
		Version  "0.1.0" — конкретный релиз; важнее Channel; после первой загрузки берётся с диска
		Build    "santi" (по умолчанию) | "santi.min" | "santi-demo" | "windui"
		Cache    false — не хранить сборку в workspace экзекутора (по умолчанию хранит:
		         без сети берётся сохранённая, не изменилась — не качается заново)
		Reload   true — не брать текст, уже скачанный в этой сессии
		Silent   true — не писать предупреждения в консоль

	В сессии кэшируется текст сборки, а не объект библиотеки: каждый вызов даёт свежий экземпляр,
	поэтому повторный запуск скрипта после Destroy() работает.
]]

local options = ...
if type(options) ~= "table" then
	options = {}
end

local REPO = "MaGiXxScripter0/santihub-ui"
local RELEASES = "https://github.com/" .. REPO .. "/releases/"
local DIST = "https://raw.githubusercontent.com/" .. REPO .. "/dist/"
local CACHE_DIR = "santihub-ui"
local ATTEMPTS = 3

local BUILDS = {
	santi = "santi.lua",
	["santi.min"] = "santi.min.lua",
	["santi-demo"] = "santi-demo.lua",
	windui = "windui.lua",
}

local function say(text)
	if not options.Silent then
		warn("[SantiUI] " .. text)
	end
end

local build = options.Build or "santi"
local file = BUILDS[build]
if not file then
	error(string.format("[SantiUI] неизвестная сборка %q (santi, santi.min, santi-demo, windui)", tostring(build)), 2)
end

local version = options.Version and (string.gsub(tostring(options.Version), "^v", "")) or nil
local channel = options.Channel or "stable"
if not version and channel ~= "stable" and channel ~= "dev" then
	error(string.format("[SantiUI] неизвестный канал %q (stable, dev)", tostring(channel)), 2)
end

-- откуда качать: по порядку, version.json и сборка всегда берутся из одного места
local bases
if version then
	channel = "v" .. version
	bases = { RELEASES .. "download/v" .. version .. "/" }
elseif channel == "dev" then
	bases = { DIST }
else
	bases = { RELEASES .. "latest/download/", DIST }
end

local HttpService = game:GetService("HttpService")

local function httpGet(url)
	local ok, body = pcall(function()
		return game:HttpGet(url, true)
	end)
	if ok and type(body) == "string" and body ~= "" then
		return body
	end
	local requestFn = (syn and syn.request) or (http and http.request) or http_request or request
	if type(requestFn) == "function" then
		local okRequest, response = pcall(requestFn, { Url = url, Method = "GET" })
		if okRequest and type(response) == "table" and response.StatusCode == 200 and type(response.Body) == "string" then
			return response.Body
		end
	end
	return nil
end

local function fetch(url)
	for attempt = 1, ATTEMPTS do
		local body = httpGet(url)
		if body then
			return body
		end
		if attempt < ATTEMPTS then
			task.wait(attempt)
		end
	end
	return nil
end

local function decode(text)
	local ok, value = pcall(HttpService.JSONDecode, HttpService, text)
	if ok and type(value) == "table" then
		return value
	end
	return nil
end

-- 404 от GitHub приходит текстом «Not Found» — он не компилируется, так и отсеиваем
local function compiles(source)
	return type(source) == "string" and loadstring(source) ~= nil
end

-- диск: workspace экзекутора, всё в pcall — функций может не быть или папка недоступна
local canCache = options.Cache ~= false and type(readfile) == "function" and type(writefile) == "function"
local cachePath = CACHE_DIR .. "/" .. build .. "." .. channel

local function readCache()
	if not canCache then
		return nil
	end
	local function read(path)
		local ok, text = pcall(function()
			if type(isfile) == "function" and not isfile(path) then
				return nil
			end
			return readfile(path)
		end)
		return ok and text or nil
	end
	local source = read(cachePath .. ".lua")
	if not compiles(source) then
		return nil
	end
	return { source = source, meta = decode(read(cachePath .. ".json") or "") or {} }
end

local function writeCache(source, meta)
	if not canCache then
		return
	end
	pcall(function()
		if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(CACHE_DIR) then
			makefolder(CACHE_DIR)
		end
		writefile(cachePath .. ".lua", source)
		writefile(cachePath .. ".json", HttpService:JSONEncode(meta))
	end)
end

local function download()
	local cached = readCache()
	-- релиз не меняется: один раз скачали — дальше с диска
	if version and cached then
		return cached.source, cached.meta, "cache"
	end

	for index, base in ipairs(bases) do
		local manifest = decode(fetch(base .. "version.json") or "")
		if manifest and cached and manifest.commit and cached.meta.commit == manifest.commit then
			return cached.source, cached.meta, "cache"
		end
		local source = fetch(base .. file)
		if compiles(source) then
			local meta = manifest or {}
			writeCache(source, meta)
			if index > 1 then
				say("релиза нет или он недоступен — загружена сборка из main (dev)")
			end
			return source, meta, base
		end
	end

	if cached then
		say("нет связи с GitHub — загружена сохранённая сборка " .. file)
		return cached.source, cached.meta, "cache"
	end
	error("[SantiUI] не удалось загрузить " .. file .. " (" .. channel .. ") — проверьте сеть и HttpGet", 0)
end

local genv = type(getgenv) == "function" and getgenv() or _G
local memo = genv.__SantiUILoader
if type(memo) ~= "table" then
	memo = {}
	genv.__SantiUILoader = memo
end

local key = build .. "@" .. channel
local entry = not options.Reload and memo[key]
if not entry then
	local source, meta, from = download()
	entry = { source = source, meta = meta, from = from }
	memo[key] = entry
end

local chunk, compileError = loadstring(entry.source, "=" .. file)
if not chunk then
	memo[key] = nil
	error("[SantiUI] сборка " .. file .. " не компилируется: " .. tostring(compileError), 0)
end

local library = chunk()
if type(library) == "table" then
	pcall(function()
		library.Loader = {
			Build = build,
			Channel = channel,
			Version = entry.meta.version,
			Commit = entry.meta.commit,
			From = entry.from,
		}
	end)
end
return library

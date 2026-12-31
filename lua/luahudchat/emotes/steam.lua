LuaHudChat.Emotes.SteamDefaults = {
	"steambored", "steamfacepalm", "steamhappy", "steammocking", "steamsad",
	"steamsalty", "steamthis", "steamthumbsdown", "steamthumbsup",
}

local FORMAT_URL = "https://community.fastly.steamstatic.com/economy/emoticonlarge/%s"
local STCDN = "https://cdn.steam.tools/"

local function addDefault()
	LuaHudChat.Emotes.CategoryIcons.Steam = "games/16/all.png"

	for _, name in ipairs(LuaHudChat.Emotes.SteamDefaults) do
		LuaHudChat.Emotes.AddEmote(name, {
			texture = string.format(FORMAT_URL, name),
			category = "Steam",
		})
	end
end
addDefault()

local LOAD_ALL = CreateClientConVar("hud_saytext_emotes_steam", "1", true, false, "Enable fetching and parsing all Steam emotes (currently ~93,000)", 0, 1)

local function log(...)
	Msg("[LuaHudChat:Emotes:Steam] ")
	print(...)
end

local json = include("luahudchat/thirdparty/json.lua")

local lastManifest
local lastChecked = 0
if file.Exists("luahudchat/stmanifest.txt", "DATA") then
	local f = file.Read("luahudchat/stmanifest.txt", "DATA")
	local split = string.Explode(":", f)
	lastManifest = split[1]
	lastChecked = tonumber(split[2]) or 0
end

local function parseEmotes()
	local data = json.decode(file.Read("luahudchat/steam_emotes.json"))
	if not data then
		log("Failed to parse Steam emotes :(")
		return
	end

	for _, emote in ipairs(data.items) do
		local name = emote[1]
		name = name:sub(2, -2)
		local url = string.format(FORMAT_URL, name)

		LuaHudChat.Emotes.AddEmote(name, {
			texture = url,
			category = "Steam",
		})
	end

	-- force gc
	data = nil
end

local function fetchAndParse()
	if os.time() > lastChecked + (24 * 60 * 60) then
		http.Fetch(STCDN .. "manifest.json", function(body)
			local data = json.decode(body)
			if not data then
				if file.Exists("luahudchat/steam_emotes.json", "DATA") then
					log("Failed to parse steam.tools manifest for updates, using local copy")
				else
					log("Failed to parse steam.tools manifest, and no local copy, no Steam emotes :(")
				end
				return
			end

			local dataset = data.datasets["data/emote_catalog_v3.json"]
			if dataset.sha8 ~= lastManifest then
				log("Updating local Steam emotes...")
				http.Fetch(STCDN .. dataset.path, function(ebody)
					file.Write("luahudchat/steam_emotes.json", ebody)
					file.Write("luahudchat/stmanifest.txt", dataset.sha8 .. ":" .. os.time())
					log("Updated local Steam emotes")
					parseEmotes()
				end, function(err)
					if file.Exists("luahudchat/steam_emotes.json", "DATA") then
						log("Failed to fetch Steam emotes, using local copy")
						log(err)
						parseEmotes()
					else
						log("Failed to fetch Steam emotes, no local copy :(")
						log(err)
					end
				end)
			else
				log("Steam emotes up to date.")
				file.Write("luahudchat/stmanifest.txt", lastManifest .. ":" .. os.time())
				parseEmotes()
			end
		end, function(err)
			if file.Exists("luahudchat/steam_emotes.json", "DATA") then
				log("Failed to fetch steam.tools manifest for updates, using local copy")
				log(err)
				parseEmotes()
			else
				log("Failed to fetch steam.tools manifest, and no local copy, no Steam emotes :(")
				log(err)
			end
		end)
	else
		if file.Exists("luahudchat/steam_emotes.json", "DATA") then
			parseEmotes()
		else
			error("[LuaHudChat:Emotes:Steam] Somehow didn't have local copy of Steam emotes whilst having manifest data???")
		end
	end
end

if LOAD_ALL:GetBool() then
	fetchAndParse()
end
cvars.AddChangeCallback("hud_saytext_emotes_steam", function(_, _, new)
	local v = tobool(new)

	local catCount = #LuaHudChat.Emotes.Categories.Steam
	local defCount = #LuaHudChat.Emotes.SteamDefaults
	if v == true and catCount == defCount then
		fetchAndParse()
	elseif v == false then
		if catCount > defCount then
			log("Emotes will not load for future sessions.")
		end
	end
end, "toggle")

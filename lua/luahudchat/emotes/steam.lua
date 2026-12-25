do return end -- 92k entries...

local lastManifest
local lastChecked = 0
if file.Exists("luahudchat/stmanifest.txt", "DATA") then
	local f = file.Read("luahudchat/stmanifest.txt", "DATA")
	local split = string.Explode(":", f)
	lastManifest = split[1]
	lastChecked = tonumber(split[2]) or 0
end

local function log(...)
	Msg("[LuaHudChat:Emotes:Steam] ")
	print(...)
end

local FORMAT_EMOTICON = "https://community.fastly.steamstatic.com/economy/emoticon/%s"
local FORMAT_IMAGE = "https://community.fastly.steamstatic.com/economy/image/%s/64fx64f"
local function parseEmotes()
	local data = util.JSONToTable(file.Read("luahudchat/steam_emotes.json"), true)
	if not data then
		log("Failed to parse Steam emotes :(")
		return
	end

	LuaHudChat.Emotes.CategoryIcons.Steam = "games/16/all.png"

	for _, emote in ipairs(data.items) do
		local name = emote[1]
		name = name:sub(2, #name - 1)
		local url = string.format(FORMAT_EMOTICON, name)

		local image = emote[6]
		if image then
			url = string.format(FORMAT_IMAGE, image)
		end

		LuaHudChat.Emotes.AddEmote(name, {
			texture = url,
			category = "Steam",
		})
	end

	-- force gc
	data = nil
end

local STCDN = "https://cdn.steam.tools/"
if os.time() > lastChecked + (24 * 60 * 60) then
	http.Fetch(STCDN .. "manifest.json", function(body)
		local data = util.JSONToTable(body)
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

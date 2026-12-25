do
	local cat = "Silk Icons"
	LuaHudChat.Emotes.CategoryIcons[cat] = "icon16/emoticon_smile.png"

	local pfx = "icon16/"
	local files = file.Find("materials/" .. pfx .. "*.png", "GAME")
	for _, filename in ipairs(files) do
		local name = string.StripExtension(filename)
		LuaHudChat.Emotes.AddEmote(name, {
			texture = pfx .. filename,
			category = cat,
			width = 16,
			pixel = true,
		})
	end
end

do
	local cat = "Silk Icons: Flags"
	LuaHudChat.Emotes.CategoryIcons[cat] = "icon16/flag_blue.png"

	local fixes = {
		flag_europeanunion = "flag_eu",
	}

	local pfx = "flags16/"
	local files = file.Find("materials/" .. pfx .. "*.png", "GAME")
	for _, filename in ipairs(files) do
		local name = "flag_" .. string.StripExtension(filename)

		local fix = fixes[name]
		if fix then
			name = fix
		end

		LuaHudChat.Emotes.AddEmote(name, {
			texture = pfx .. filename,
			category = cat,
			width = 16,
			pixel = true,
		})
	end

	LuaHudChat.Emotes.AddEmote("pirate_flag", {
		texture = "../resource/localization/en-pt.png",
		category = "Silk Icons: Flags",
		width = 16,
		pixel = true,
	})
end

do
	local cat = "Game Icons"
	LuaHudChat.Emotes.CategoryIcons[cat] = "icon16/controller.png"

	local fixes = {
		all = "steam",
	}

	local pfx = "games/16/"
	local files = file.Find("materials/" .. pfx .. "*.png", "GAME")
	for _, filename in ipairs(files) do
		local name = string.StripExtension(filename)

		local fix = fixes[name]
		if fix then
			name = fix
		end

		LuaHudChat.Emotes.AddEmote(name, {
			texture = pfx .. filename,
			category = cat,
			width = 16,
			pixel = true,
		})
	end

	LuaHudChat.Emotes.AddEmote("steam_old", {
		texture = "vgui/resource/icon_steam",
		category = cat,
		width = 16,
		pixel = true,
	})
end

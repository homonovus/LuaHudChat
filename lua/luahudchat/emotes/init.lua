local _M = {
	---@type table<string, Emote>
	Registered = {},

	---@type table<string, string>
	Aliases = {},

	---@type table<string, string>
	CharToName = {},

	---A list of names for UniqueName to compare against, encompassing both Registered and Aliases
	---@type table<string, true>
	KnownNames = {},

	---@type table<string, string[]>
	Categories = {},

	---@type table<string, string>
	CategoryIcons = {},
}

---@class Emote
---@field texture string
---@field aliases? string[] Additional names
---@field char? string Character to associate with this emote (e.g. emoji)
---@field width? number
---@field pixel? boolean Whether or not to render the emote as pixelated
---@field category? string

local FORMAT_UNIQUE = "%s~%d"
local function UniqueName(name)
	if not _M.KnownNames[name] then
		_M.KnownNames[name] = true
		return name
	end

	local i = 1
	while true do
		local new = string.format(FORMAT_UNIQUE, name, i)
		if not _M.KnownNames[new] then
			_M.KnownNames[new] = true
			return new
		end

		i = i + 1
	end
end

---Adds an emote
---@param name string
---@param data Emote
function _M.AddEmote(name, data)
	if not name:match("[a-zA-Z0-9_]+") then
		ErrorNoHaltWithStack(string.format("Emote %q has invalid characters.", name))
		name = name:gsub("[^a-zA-Z0-9_]", "_")
	end
	name = UniqueName(name)

	assert(data.texture ~= nil, string.format("Tried to add emote %q without a texture!", name))
	if not data.category then
		data.category = "Unsorted"
		ErrorNoHaltWithStack(string.format("Emote %q is missing a category, please consider setting one.", name))
	end
	if not _M.Categories[data.category] then
		_M.Categories[data.category] = {}
	end

	_M.Registered[name] = data
	table.insert(_M.Categories[data.category], name)

	if data.aliases then
		for _, a in ipairs(data.aliases) do
			local alias = UniqueName(a)
			_M.Aliases[alias] = name
		end
	end

	if data.char then
		assert(_M.CharToName[data.char] == nil, string.format("Tried to register %q to a character (%q), but the character is already an emote!", name, data.char))
		_M.CharToName[data.char] = name
	end
end

LuaHudChat.Emotes = _M

file.CreateDir("luahudchat/emotes")

-- ALWAYS LOAD ME FIRST, this is basically the "truth table" of standard names
-- (obviously you can rename it and change the emoji set used but it should still be loaded first)
include("twemoji.lua")

include("silk.lua")
include("steam.lua")

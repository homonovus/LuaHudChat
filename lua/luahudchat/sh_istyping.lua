local TAG = "https://github.com/Facepunch/garrysmod-requests/issues/3075"

LHC_IsTyping = LHC_IsTyping or setmetatable({}, {__mode = "k"})

---@class Player
local PLAYER = FindMetaTable("Player")
PLAYER.origIsTyping = PLAYER.origIsTyping or PLAYER.IsTyping
function PLAYER:IsTyping()
	return LHC_IsTyping[self] or self:origIsTyping()
end

if SERVER then
	util.AddNetworkString(TAG)
	net.Receive(TAG, function(len, ply)
		local typing = net.ReadBit()
		LHC_IsTyping[ply] = typing == 1 and true or nil

		net.Start(TAG)
		net.WritePlayer(ply)
		net.WriteBit(tobool(typing))
		net.SendOmit(ply)
	end)
else
	net.Receive(TAG, function(len)
		local ply = net.ReadPlayer()
		local typing = net.ReadBit()
		LHC_IsTyping[ply] = typing == 1 and true or nil
	end)

	hook.Add("OnTextEntryGetFocus", TAG, function(panel)
		if LuaChatPanel and LuaChatPanel:IsValid() then
			local chatInput = LuaChatPanel.m_ChatInput
			if chatInput and chatInput:IsValid() and panel == chatInput:GetInputPanel() then
				LHC_IsTyping[LocalPlayer()] = true
				net.Start(TAG)
				net.WriteBit(true)
				net.SendToServer()
			end
		end
	end)
	hook.Add("OnTextEntryLoseFocus", TAG, function(panel)
		if LuaChatPanel and LuaChatPanel:IsValid() then
			local chatInput = LuaChatPanel.m_ChatInput
			if chatInput and chatInput:IsValid() and panel == chatInput:GetInputPanel() then
				LHC_IsTyping[LocalPlayer()] = nil
				net.Start(TAG)
				net.WriteBit(false)
				net.SendToServer()
			end
		end
	end)
	hook.Add("FinishChat", TAG, function()
		LHC_IsTyping[LocalPlayer()] = nil
		net.Start(TAG)
		net.WriteBit(false)
		net.SendToServer()
	end)
end

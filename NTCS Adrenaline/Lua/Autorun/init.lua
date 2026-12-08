
NTCS_Adrenaline = {}
NTCS_Adrenaline.Name = "Adrenaline"
NTCS_Adrenaline.Version = "1.0.0h0"
NTCS_Adrenaline.VersionNum = 02000032
NTCS_Adrenaline.MinNTVersion = "2.0.0"
NTCS_Adrenaline.MinNTVersionNum = 02000000
NTCS_Adrenaline.Path = table.pack(...)[1]

-- Initialise C# Classes needed
dofile(NTCS_Adrenaline.Path.."/Lua/Library/NeurotraumaLib.lua")
NTCS.Info.RegisterAddon(NTCS_Adrenaline)

local NTLuaEnabledMsg = "Error loading NTCS Adrenaline: Lua Neurotrauma is enabled!"
local NTCSNotEnabledMsg = "Error loading NTCS Adrenaline: It appears Neurotrauma CS isn't loaded!"

-- Serverside + Singleplayer code
if (Game.IsMultiplayer and SERVER) or not Game.IsMultiplayer then
	Timer.Wait(function()

	-- NT is the table initialised in Lua Neurotrauma and not present in NTCS. If this returns true, NT Lua is active.
	if NT ~= nil then
		print(NTLuaEnabledMsg)
		Game.SendMessage(NTLuaEnabledMsg, ChatMessageType.Server)
		return
	end

	-- If Info cannot be found it's because the initialization line above did not trigger since NTCS isn't active.
	if NTCS.Info == nil then
		print(NTCSNotEnabledMsg)
		Game.SendMessage(NTCSNotEnabledMsg, ChatMessageType.Server)
		return
	end

	end, 1)
end
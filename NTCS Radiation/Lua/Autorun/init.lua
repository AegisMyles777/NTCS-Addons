NTCS_Radiation = {} -- Neurotrauma Radiation
NTCS_Radiation.Name="Radiation"
NTCS_Radiation.Version = "1.0.0"
NTCS_Radiation.VersionNum = 01000000
NTCS_Radiation.MinNTVersion = "2.0.0"
NTCS_Radiation.MinNTVersionNum = 02000000
NTCS_Radiation.Path = table.pack(...)[1]

dofile(NTCS_Radiation.Path.."/Lua/Library/NeurotraumaLib.lua")
NTCS.Info.RegisterAddon(NTCS_Radiation)

local NTLuaEnabledMsg = "Error loading NTCS Radiation: Lua Neurotrauma is enabled!"
local NTCSNotEnabledMsg = "Error loading NTCS Radiation: It appears Neurotrauma CS isn't loaded!"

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

		-- Lua Content Scripts SP/MP:
		dofile(NTCS_Radiation.Path .. "/Lua/Scripts/helperfunctions.lua")
        dofile(NTCS_Radiation.Path .. "/Lua/Scripts/afflictions.lua")
        --dofile(NTCS_Radiation.Path .. "/Lua/Scripts/items.lua")
	end, 1)
else
	Timer.Wait(function()

		if NT ~= nil then
			print(NTLuaEnabledMsg)
			Game.SendMessage(NTLuaEnabledMsg, ChatMessageType.Server)
			return
		end

		if NTCS.Info == nil then
			print(NTCSNotEnabledMsg)
			Game.SendMessage(NTCSNotEnabledMsg, ChatMessageType.Server)
			return
		end

	end, 1)
end

Timer.Wait(function()
	dofile(NTCS_Radiation.Path .. "/Lua/Scripts/config.lua")
end, 1)
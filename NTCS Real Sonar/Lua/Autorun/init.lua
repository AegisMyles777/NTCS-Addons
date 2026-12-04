-- Most of this code has been lifted from NT Eyes , you should go check it out. Thank you POSTACI.
-- Set up dictonary
NTCS_RSonar = {}
NTCS_RSonar.Name = "Real Sonar"
NTCS_RSonar.Version = "1.0.0h0"
NTCS_RSonar.VersionNum = 000000001
NTCS_RSonar.MinNTVersion = "A1.12.1"
NTCS_RSonar.MinNTVersionNum = 01120100
NTCS_RSonar.Path = table.pack(...)[1]

-- Initialise C# Classes needed
dofile(NTCS_RSonar.Path.."/Lua/Library/NeurotraumaLib.lua")
NTCS.Info.RegisterAddon(NTCS_RSonar)

local NTLuaEnabledMsg = "Error loading NTCS Real Sonar: Lua Neurotrauma is enabled!"
local NTCSNotEnabledMsg = "Error loading NTCS Real Sonar: It appears Neurotrauma CS isn't loaded!"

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

	dofile(NTCS_Thermal.Path .. "/Lua/Scripts/Server/HumanUpdate.lua") 		        -- HumanUpdates.
	dofile(NTCS_Thermal.Path .. "/Lua/Scripts/Server/NTCSRealSonarOverrides.lua") 	-- Override needed functions and make it interact with NTCS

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
	dofile(NTCS_RSonar.Path .. "/Lua/Scripts/Shared/ConfigData.lua") 	    --Config.
end, 1)
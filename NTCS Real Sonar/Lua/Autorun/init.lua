-- Most of this code has been lifted from NT Eyes , you should go check it out. Thank you POSTACI.
-- Set up dictonary
NTRSONAR = {}
NTRSONAR.Name = "Real Sonar"
NTRSONAR.Version = "1.0.0h0"
NTRSONAR.VersionNum = 000000001
NTRSONAR.MinNTVersion = "A1.12.1"
NTRSONAR.MinNTVersionNum = 01120100
NTRSONAR.Path = table.pack(...)[1]
-- I don't think this is required.
NTRSONAR.UpdateAfflictions = {}
NTRSONAR.UpdateLimbAfflictions = {}
NTRSONAR.UpdateBloodAfflictions = {}

Timer.Wait(function ()
    if NTC ~= nil then
        NTC.RegisterExpansion(NTRSONAR)
    end
end, 1)

-- Ensure that NT is installed.
Timer.Wait(function()
	if (SERVER or (CLIENT and not Game.IsMultiplayer)) and (NTC == nil) then --check if NT is installed
		print("Error loading NT Real Sonar: It Seems Neurotrauma isn't loaded!")
		return
	end

    --Server Side scripts
	if SERVER or (CLIENT and not Game.IsMultiplayer) then
    	dofile(NTRSONAR.Path .. "/Lua/Scripts/Server/humanUpdate.lua") --HumanUpdates.
	end

end, 1)

-- Most of this code has been lifted from NT Eyes , you should go check it out. Thank you POSTACI.
-- Set up dictonary
NTCS_BIO_Printer = {}
NTCS_BIO_Printer.Name = "Bio Printer Remake"
NTCS_BIO_Printer.Version = "1.0.0h0"
NTCS_BIO_Printer.VersionNum = 000000001
NTCS_BIO_Printer.MinNTVersion = "A1.12.1"
NTCS_BIO_Printer.MinNTVersionNum = 01120100
NTCS_BIO_Printer.Path = table.pack(...)[1]

Timer.Wait(function ()
    if NTC ~= nil then
        NTC.RegisterExpansion(NTCS_BIO_Printer)
    end
end, 1)

-- Ensure that NT is installed.
Timer.Wait(function()
	if (SERVER or (CLIENT and not Game.IsMultiplayer)) and (NTC == nil) then --check if NT is installed
		print("Error loading NTCS BIO Printer: It Seems Neurotrauma isn't loaded!")
		return
	end

    --Server Side scripts
	if SERVER or (CLIENT and not Game.IsMultiplayer) then
    	dofile(NTCS_BIO_Printer.Path .. "/Lua/Scripts/Server/humanUpdate.lua") --HumanUpdates.
	end

end, 1)


NTCS_RSonar.ConfigData = {
	NTCS_RSonar_Header1 = { name = NTCS_RSonar.Name, type = "category"},

	NTCS_RSonar_HeaderTemp = { name = "------------------------------- Real Sonar Settings -------------------------------", type = "category" },
	
	SonarScaling = {
		name = "Real Sonar Scaling",
		default = 1,
		range = { 0, 5 },
		type = "float",
		description = "Scales the damage of the sonar.",
		group = true,
		resettable = true,
	},
}

--this adds above config options to the Neurotrauma config menu
NTCS.Config.AddConfigOptions(NTCS_RSonar)

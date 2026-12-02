NTCS_Radiation.ConfigData = {
	
	NTCS_Radiation_radiationExposureDecayMultiplier = {
        name = "ntconfigname.radiationExposureDecayMultiplier",
        description = "ntconfigdescription.radiationExposureDecayMultiplier",
        default = 1,
        range = { 0, 10 },
        type = "float",
        group = true,
    },

    NTCS_Radiation_radiationSicknessToExposureMultiplier = {
        name = "ntconfigname.radiationSicknessToExposureMultiplier",
        description = "ntconfigdescription.radiationSicknessToExposureMultiplier",
        default = 0.8,
        range = { 0, 10 },
        type = "float",
        group = true,
    },
    

    NTCS_Radiation_cancerChanceMultiplier = {
        name = "ntconfigname.cancerChanceMultiplier",
        description = "ntconfigdescription.cancerChanceMultiplier",
        default = 0.01,
        range = { 0, 1 },
        type = "float",
        group = true,
    },

    NTCS_Radiation_malignantCancerChance = {
        name = "ntconfigname.malignantCancerChance",
        description = "ntconfigdescription.malignantCancerChance",
        default = 0.5,
        range = { 0, 1 },
        type = "float",
        group = true,
    },

    NTCS_Radiation_cancerSpreadChanceMultiplier = {
        name = "ntconfigname.cancerSpreadChanceMultiplier",
        description = "ntconfigdescription.cancerSpreadChanceMultiplier",
        default = 0.01,
        range = { 0, 1 },
        type = "float",
        group = true,
    },
}

NTCS.Config.AddConfigOptions(NTCS_Radiation)

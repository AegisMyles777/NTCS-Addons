NTCS_Eyes.ConfigData = {

    NTCS_Eyes_lightBoost = {
        name = "ntconfigname.lightBoost",
        description = "ntconfigdescription.lightBoost",
        default = 0,
        range = { -255, 255 },
        type = "float",
        group = true,
		resettable = true,
    },

    NTCS_Eyes_eyeDamageMultiplier = {
        name = "ntconfigname.eyeDamageMultiplier",
        description = "ntconfigdescription.eyeDamageMultiplier",
        default = 1,
        range = { 0, 10 },
        type = "float",
        group = true,
		resettable = true,
    },

    NTCS_Eyes_pressureDamageMultiplier = {
        name = "ntconfigname.pressureDamageMultiplier",
        description = "ntconfigdescription.pressureDamageMultiplier",
        default = 1,
        range = { 0, 10 },
        type = "float",
        group = true,
		resettable = true,
    },

    NTCS_Eyes_cataractChanceMultiplier = {
        name = "ntconfigname.cataractChanceMultiplier",
        description = "ntconfigdescription.cataractChanceMultiplier",
        default = 1,
        range = { 0, 10 },
        type = "float",
        group = true,
		resettable = true,
    },

    NTCS_Eyes_disableRetinopathy = {
        name = "ntconfigname.disableRetinopathy",
        description = "ntconfigdescription.disableRetinopathy",
        default = false,
        type = "bool",
    },
}

NTCS.Config.AddConfigOptions(NTCS_Eyes)
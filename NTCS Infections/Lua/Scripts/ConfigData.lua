NTCS_Infections.ConfigData = {

    NTCS_Infections_infectionDifficulty = {
        name = "ntconfigname.infectionDifficulty",
        description = "ntconfigdescription.infectionDifficulty",
        default = 1,
        range = { 0, 10 },
        type = "float",
        group = true,
        resettable = true,
    },

    NTCS_Infections_necFascSpeed = {
        name = "ntconfigname.necFascSpeed",
        description = "ntconfigdescription.necFascSpeed",
        default = 1,
        range = { 0, 10 },
        type = "float",
		group = true,
        resettable = true,
    },

    NTCS_Infections_pneumoniaSpeed = {
        name = "ntconfigname.pneumoniaSpeed",
        description = "ntconfigdescription.pneumoniaSpeed",
        default = 1,
        range = { 0, 10 },
        type = "float",
		group = true,
        resettable = true,
    },

    NTCS_Infections_strepPrevalence = {
        name = "ntconfigname.strepPrevalence",
        description = "ntconfigdescription.strepPrevalence",
        default = 4,
        range = { 0, 999 },
        type = "float",
		group = true,
        resettable = true,
    },

    NTCS_Infections_staphPrevalence = {
        name = "ntconfigname.staphPrevalence",
        description = "ntconfigdescription.staphPrevalence",
        default = 6,
        range = { 0, 999 },
        type = "float",
		group = true,
        resettable = true,
    },

    NTCS_Infections_pseudoPrevalence = {
        name = "ntconfigname.pseudoPrevalence",
        description = "ntconfigdescription.pseudoPrevalence",
        default = 1,
        range = { 0, 999 },
        type = "float",
		group = true,
        resettable = true,
    },

    NTCS_Infections_provoPrevalence = {
        name = "ntconfigname.provoPrevalence",
        description = "ntconfigdescription.provoPrevalence",
        default = 4,
        range = { 0, 999 },
        type = "float",
		group = true,
        resettable = true,
    },

    NTCS_Infections_aeroPrevalence = {
        name = "ntconfigname.aeroPrevalence",
        description = "ntconfigdescription.aeroPrevalence",
        default = 2,
        range = { 0, 999 },
        type = "float",
		group = true,
        resettable = true,
    },

    NTCS_Infections_mrsaPrevalence = {
        name = "ntconfigname.mrsaPrevalence",
        description = "ntconfigdescription.mrsaPrevalence",
        default = 0,
        range = { 0, 999 },
        type = "float",
		group = true,
        resettable = true,
    },

    NTCS_Infections_mrChance = {
        name = "ntconfigname.mrChance",
        description = "ntconfigdescription.mrChance",
        default = 0.3,
        range = { 0, 1 },
        type = "float",
		group = true,
        resettable = true,
    },

    NTCS_Infections_viralSpreadChance = {
        name = "ntconfigname.viralSpreadChance",
        description = "ntconfigdescription.viralSpreadChance",
        default = 0.1,
        range = { 0, 1 },
        type = "float",
		group = true,
        resettable = true,
    },

    NTCS_Infections_europanChance = {
        name = "ntconfigname.europanChance",
        description = "ntconfigdescription.europanChance",
        default = 120,
        range = { 1, 999 },
        type = "float",
		group = true,
        resettable = true,
    },

    NTCS_Infections_influenzaChance = {
        name = "ntconfigname.influenzaChance",
        description = "ntconfigdescription.influenzaChance",
        default = 100,
        range = { 1, 999 },
        type = "float",
		group = true,
        resettable = true,
    },

    NTCS_Infections_coldChance = {
        name = "ntconfigname.coldChance",
        description = "ntconfigdescription.coldChance",
        default = 80,
        range = { 1, 999 },
        type = "float",
		group = true,
        resettable = true,
    },
}

NTCS.Config.AddConfigOptions(NTCS_Infections)
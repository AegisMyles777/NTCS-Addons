

local affLoader = NTCS.AfflictionsLoader("NTCS Thermal")
local builder = NTCS.AfflictionPrefabBuilder("NTCS Thermal")


--#region LimbAfflictions

-- nervedamage
affLoader:Register(
    builder:New("nervedamage")
    :SetStrengths(0,100,0)
    :IsLimbSpecific(true)
    :SetPriority(NTCS.AfflictionsPriority.HIGH)
    :SetUpdateAction(function(C, ID, Limb, dT)

	end)
	:Build()
)

-- nervedamage
affLoader:Register(
    builder:New("muscledamage")
    :SetStrengths(0,100,0)
    :IsLimbSpecific(true)
    :SetPriority(NTCS.AfflictionsPriority.HIGH)
    :SetUpdateAction(function(C, ID, Limb, dT)

	end)
	:Build()
)

--#endregion


--#region BloodAfflictions

-- mannainfluence
affLoader:Register(
    builder:New("mannainfluence")
    :SetStrengths(0,100,0)
    :SetPriority(NTCS.AfflictionsPriority.HIGH)
    :SetUpdateAction(function(C, ID, Limb, dT)

	end)
	:Build()
)

--#endregion


--#region Afflictions

-- acoustictrauma
affLoader:Register(
    builder:New("acoustictrauma")
    :SetStrengths(0,100,0)
    :SetPriority(NTCS.AfflictionsPriority.HIGH)
    :SetUpdateAction(function(C, ID, Limb, dT)

	end)
	:Build()
)

-- vibrationdamage
affLoader:Register(
    builder:New("vibrationdamage")
    :SetStrengths(0,100,0)
    :SetPriority(NTCS.AfflictionsPriority.HIGH)
    :SetUpdateAction(function(C, ID, Limb, dT)

	end)
	:Build()
)

-- rupturedlung
affLoader:Register(
    builder:New("rupturedlung")
    :SetStrengths(0,100,0)
    :SetPriority(NTCS.AfflictionsPriority.HIGH)
    :SetUpdateAction(function(C, ID, Limb, dT)

	end)
	:Build()
)

-- brainhemorrhage
affLoader:Register(
    builder:New("brainhemorrhage")
    :SetStrengths(0,100,0)
    :SetPriority(NTCS.AfflictionsPriority.HIGH)
    :SetUpdateAction(function(C, ID, Limb, dT)

	end)
	:Build()
)

-- photopsia
affLoader:Register(
    builder:New("photopsia")
    :SetStrengths(0,100,0)
    :SetPriority(NTCS.AfflictionsPriority.HIGH)
    :SetUpdateAction(function(C, ID, Limb, dT)

	end)
	:Build()
)

-- aphasia
affLoader:Register(
    builder:New("aphasia")
    :SetStrengths(0,100,0)
    :SetPriority(NTCS.AfflictionsPriority.HIGH)
    :SetUpdateAction(function(C, ID, Limb, dT)

	end)
	:Build()
)

-- ataxia
affLoader:Register(
    builder:New("ataxia")
    :SetStrengths(0,100,0)
    :SetPriority(NTCS.AfflictionsPriority.HIGH)
    :SetUpdateAction(function(C, ID, Limb, dT)

	end)
	:Build()
)

-- mannaoverdose
affLoader:Register(
    builder:New("mannaoverdose")
    :SetStrengths(0,100,0)
    :SetPriority(NTCS.AfflictionsPriority.HIGH)
    :SetUpdateAction(function(C, ID, Limb, dT)

	end)
	:Build()
)

--#endregion

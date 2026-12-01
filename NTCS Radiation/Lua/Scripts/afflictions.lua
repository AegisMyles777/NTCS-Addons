local affLoader = NTCS.AfflictionsLoader(NTCS_Radiation.Name)
local builder = NTCS.AfflictionPrefabBuilder()

NTCS_Radiation.affectedOrgansDamage = {
    "heart",
    "liver",
    "lung",
    "kidney"
}

NTCS_Radiation.affectedOrgansCancer = {
    "heart",
    "liver",
    "lung",
    "brain"
}

NTCS_Radiation.affectedLimbsCancer = {
    LimbType.LeftArm,
    LimbType.RightArm,
    LimbType.LeftLeg,
    LimbType.RightLeg
}

affLoader:Register(
    builder:New("radiationexposure")
    :SetPriority(NTCS.AfflictionsPriority.LOW)
    :SetUpdateAction(function(C, ID, Limb, dT)

        local str = C:GetAfflictionStrength(ID)

        -- Execute threshold
        if str >= 99 then
            C:AddAffliction("neurotrauma", 1000)
            return
        end



        -- Limb Cancer
        for limb in NTCS_Radiation.affectedLimbs do
        
            if (NTCS.HF.Chance(str * NTCS.Config.Get("NTCS_Radiation_cancerChanceMultiplier", 0.01) * dT)) then
                
                NTCS_Radiation.GiveLimbCancer(limb, NTCS.HF.Chance(NTCS.Config.Get("NTCS_Radiation_malignantCancerChance", 0.5)))

            end
        end

        for organ in NTCS_Radiation.affectedOrgansDamage do
        
            if (NTCS.HF.Chance(str * NTCS.Config.Get("NTCS_Radiation_cancerChanceMultiplier", 0.01) * dT)) then
                
                NTCS_Radiation.GiveOrganCancer(organ, NTCS.HF.Chance(NTCS.Config.Get("NTCS_Radiation_malignantCancerChance", 0.5)))

            end
        end

        C:AddAffliction(ID, -0.01 * NTCS.Config.Get("NTCS_Radiation_radiationExposureDecayMultiplier", 1) * dT)
    end)
    :Build()
)

affLoader:Override(
    builder:New("radiationsickness")
    :SetStrengths(0, 200, 0)
    :SetUpdateAction(function(C, ID, Limb, dT)

        local str = C:GetAfflictionStrength(ID)

        for limb in NTCS.HF.LimbsToCheck do
            C:AddAfflictionLimb("burn", limb, NTCS.HF.RandomRange(0.1, 0.25) * str)
            C:AddAfflictionLimb("bleeding", limb, NTCS.HF.RandomRange(0.05, 0.2) * str)
        end

        for organ in NTCS_Radiation.affectedOrgansDamage do
            C:AddAffliction(organ.."damage", NTCS.HF.RandomRange(0.2, 0.3) * str)
        end

        local amount = str * NTCS.Config.Get("NTCS_Radiation_radiationSicknessToExposureMultiplier", 0.8)

        C:AddAffliction("radiationexposure", amount)
        C:SetAffliction(ID, 0)
    end)
    :Build()
)

function NTCS_Radiation.BegningCancer(C, ID, Limb, dT)

    local str = C:GetAfflictionStrength(ID)



end































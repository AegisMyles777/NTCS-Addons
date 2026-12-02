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
                
                NTCS_Radiation.GiveLimbCancer(C.Human, limb, NTCS.HF.Chance(NTCS.Config.Get("NTCS_Radiation_malignantCancerChance", 0.5)))

            end
        end

        -- organ cancer
        for organ in NTCS_Radiation.affectedOrgansCancer do
        
            if (NTCS.HF.Chance(str * NTCS.Config.Get("NTCS_Radiation_cancerChanceMultiplier", 0.01) * dT)) then
                
                NTCS_Radiation.GiveOrganCancer(C.Human, organ, NTCS.HF.Chance(NTCS.Config.Get("NTCS_Radiation_malignantCancerChance", 0.5)))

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

function LungCancer(C, ID, Limb, dT)

    local str = C:GetAfflictionStrength(ID)

    -- the almighty pyramid of symptoms
    if str >= 10 then
        if NTCS.HF.Chance(str * 0.25) then
            C:SetSymptomTrue("coughing")
        end

        if str >= 25 then
            if NTCS.HF.Chance(str * 0.25) then
                C:SetSymptomTrue("abdominaldiscomfort")
            end

            if NTCS_Radiation.IsBegnignFromID(ID) then
                NTCS_Radiation.SpreadCancer(C, ID, Limb, dT)
            end

            if str >= 50 then
                if NTCS.HF.Chance(str * 0.25) then
                    C:SetSymptomTrue("shortnessofbreath")
                end

                if str >= 75 then
                    if NTCS.HF.Chance(str * 0.25) then
                        C:SetSymptomTrue("chestpain")
                    end
                end
            end
        end
    end

    -- lung damage
    C:AddAffliction("lungdamage", str * 0.05* dT)


    local growthSpeed = 0.03

    if C:HasAffliction("husk") then
        growthSpeed = 0.015
    end

    C:AddAffliction(ID, growthSpeed * NTCS.Config.Get("NTCS_Radiation_cancerGrowthMultiplier", 1) * dT)

end

affLoader:Register(
    builder:New("malcancerlung")
    :SetStrengths(0, 100, 0)
    :SetPriority(NTCS.AfflictionsPriority.LOW)
    :SetUpdateAction(LungCancer)
    :Build()
)

affLoader:Register(
    builder:New("bencancerlung")
    :SetStrengths(0, 100, 0)
    :SetPriority(NTCS.AfflictionsPriority.LOW)
    :SetUpdateAction(LungCancer)
    :Build()
)

function LiverCancer (C, ID, Limb, dT)

    local str = C:GetAfflictionStrength(ID)

    if str >= 10 then
        if NTCS.HF.Chance(str * 0.25) then
            C:SetSymptomTrue("abdominaldiscomfort")
        end

        if NTCS.HF.Chance(str * 0.25) then
                C:SetSymptomTrue("nausea_nt")
            end

        if str >= 25 then
            
            if NTCS.HF.Chance(str * 0.25) then
                C:SetSymptomTrue("vomiting")
            end

            if NTCS_Radiation.IsBegnignFromID(ID) then
                NTCS_Radiation.SpreadCancer(C, ID, Limb, dT)
            end

            if str >= 50 then
                if NTCS.HF.Chance(str * 0.25) then
                    C:SetSymptomTrue("vomitingblood")
                end

                if str >= 75 then
                    if NTCS.HF.Chance(str * 0.25) then
                        C:SetSymptomTrue("jaundice")
                    end
                end
            end
        end
    end

    -- liver damage
    C:AddAffliction("liverdamage", str * 0.05* dT)

    local growthSpeed = 0.03

    if C:HasAffliction("husk") then
        growthSpeed = 0.015
    end

    C:AddAffliction(ID, growthSpeed * NTCS.Config.Get("NTCS_Radiation_cancerGrowthMultiplier", 1) * dT)

end

affLoader:Register(
    builder:New("malcancerliver")
    :SetStrengths(0, 100, 0)
    :SetPriority(NTCS.AfflictionsPriority.LOW)
    :SetUpdateAction(LiverCancer)
    :Build()
)

affLoader:Register(
    builder:New("bencancerliver")
    :SetStrengths(0, 100, 0)
    :SetPriority(NTCS.AfflictionsPriority.LOW)
    :SetUpdateAction(LiverCancer)
    :Build()
)

function HeartCancer (C, ID, Limb, dT)

    local str = C:GetAfflictionStrength(ID)

    if str >= 10 then
        if NTCS.HF.Chance(str * 0.25) then
            C:SetSymptomTrue("weakness")
        end

        if NTCS.HF.Chance(str * 0.25) then
            C:SetSymptomTrue("abdominalpain")
        end

        if str >= 25 then
            
            if NTCS.HF.Chance(str * 0.25) then
                -- lower heartrate thing
            end

            if NTCS_Radiation.IsBegnignFromID(ID) then
                NTCS_Radiation.SpreadCancer(C, ID, Limb, dT)
            end

            if str >= 50 then
                if NTCS.HF.Chance(str * 0.25) then
                    C:SetSymptomTrue("fainting")
                end

                if str >= 75 then
                    if NTCS.HF.Chance(str * 0.05) then
                        C:AddAffliction("heartattack", 100)
                    end
                end
            end
        end
    end

    -- heart damage
    C:AddAffliction("heartdamage", str * 0.05* dT)

    local growthSpeed = 0.03

    if C:HasAffliction("husk") then
        growthSpeed = 0.015
    end

    C:AddAffliction(ID, growthSpeed * NTCS.Config.Get("NTCS_Radiation_cancerGrowthMultiplier", 1) * dT)

end
















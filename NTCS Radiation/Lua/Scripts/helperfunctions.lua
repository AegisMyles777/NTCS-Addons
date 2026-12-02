
local cyber_enabled = false
if NTCS_Cybernetics then
    cyber_enabled = true
end



function NTCS_Radiation.GiveLimbCancer(character, limb, malignant)

    -- Cybernetics compat
    if NTCS_Cybernetics.HF.LimbIsCyber(character, limb) then return end
    
    -- Missing limb
    if NTCS.HF.LimbIsAmputated(character, limb) then return end

    if limb == LimbType.LeftArm or limb == LimbType.RightArm then
        if NTCS.HF.HasAffliction(character, "malcancerarm") or NTCS.HF.HasAffliction(character, "bencancerarm") then return end

        if malignant then
            NTCS.HF.AddAffliction(character, "malcancerarm", 1)
        else
            NTCS.HF.AddAffliction(character, "bencancerarm", 1)
        end

    elseif limb == LimbType.LeftLeg or limb == LimbType.RightLeg then 
        
        if NTCS.HF.HasAffliction(character, "malcancerleg") or NTCS.HF.HasAffliction(character, "bencancerleg") then return end

        if malignant then
            NTCS.HF.AddAffliction(character, "malcancerleg", 1)
        else
            NTCS.HF.AddAffliction(character, "bencancerleg", 1)
        end

    else return end

end

local organCyber = {
    ["heart"] = "ntc_cyberheart",
    ["liver"] = "ntc_cyberliver",
    ["lung"] = "ntc_cyberlung",
    ["brain"] = "ntc_cyberbrain"
}

function NTCS_Radiation.GiveOrganCancer(character, organ, malignant)

    -- Cybernetics compat
    if cyber_enabled and NTCS.HF.HasAffliction(character, organCyber[organ]) then
        return
    end
    
    -- Removed organ
    if NTCS.HF.HasAffliction(character, organ.."removed") then return end

    if NTCS.HF.HasAffliction(character, "malcancer"..organ) or NTCS.HF.HasAffliction(character, "bencancer"..organ) then return end

    local id = ""
    if malignant then id = id.."malcancer" else id = id.."bencancer" end
    NTCS.HF.AddAffliction(character, id..organ, 1)

end

function NTCS_Radiation.SpreadCancer(C, ID, Limb, dT)

    local str = C:GetAfflictionStrength(ID)
    for limb in NTCS_Radiation.affectedLimbsCancer do
        if (NTCS.HF.Chance(str * NTCS.Config.Get("NTCS_Radiation_cancerSpreadChanceMultiplier", 0.01) * dT)) then
            
            NTCS_Radiation.GiveLimbCancer(C.Human, limb, NTCS.HF.Chance(NTCS.Config.Get("NTCS_Radiation_malignantCancerChance", 0.5)))

        end
    end

    for organ in NTCS_Radiation.affectedOrgansCancer do
        if (NTCS.HF.Chance(str * NTCS.Config.Get("NTCS_Radiation_cancerSpreadChanceMultiplier", 0.01) * dT)) then
            
            NTCS_Radiation.GiveOrganCancer(C.Human, organ, NTCS.HF.Chance(NTCS.Config.Get("NTCS_Radiation_malignantCancerChance", 0.5)))

        end
    end

end

function NTCS_Radiation.IsBegnignFromID(ID)
    return string.sub(ID, 1, 3) == "ben"
end
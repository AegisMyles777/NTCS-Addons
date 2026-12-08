
NTCS_Symbiote.HF = {}

NTCS_Symbiote.HF.HasHusk = function(character)
    return NTCS.HF.GetAfflictionStrength(character,"huskinfection") > 0.1
end


NTCS_Symbiote.HF.LimbIsMetal = function(character, limbtype)
    limbtype = NTCS.HF.NormalizeLimbType(limbtype)

    local slot = NTCS.HF.LimbToProstheticSlot(limbtype)
    if slot ~= InvSlotType.None and character.Inventory ~= nil and character.Inventory.GetItemInLimbSlot(slot) ~= nil then
        return true
    end

    -- add the cyber check in case LimbIsCyber has extra conditions (you never know)
    return NTCS_Cybernetics ~= nil and NTCS_Cybernetics.HF.LimbIsCyber(character, limbtype)
end

NTCS_Symbiote.HF.ArmIsPresent = function(character, limbtype)
    return not NTCS.HF.LimbIsAmputated(character, limbtype) or NTCS_Symbiote.HF.LimbIsMetal(character, limbtype)
end


NTCS_Symbiote.HF.ParasiteBite = function(character, preferredArm)
    local otherArm = LimbType.LeftArm
    if preferredArm == LimbType.LeftArm then otherArm = LimbType.RightArm end

    -- torso is the backup in case the rest fails
    local hitLimb = LimbType.Torso
    if NTCS_Symbiote.HF.ArmIsPresent(character, preferredArm) then
        hitLimb = preferredArm
    elseif NTCS_Symbiote.HF.ArmIsPresent(character, otherArm) then
        hitLimb = otherArm
    end

    NTCS.HF.AddAfflictionLimb(character, "bleeding", hitLimb, 5)
    NTCS.HF.AddAfflictionLimb(character, "bitewounds", hitLimb, 10)
    NTCS.HF.AddAffliction(character, "stun", 0.2)

    -- if limb is prosthetic then a bite shouldn't give husk
    if not NTCS_Symbiote.HF.LimbIsMetal(character, hitLimb) and NTCS.HF.Chance(0.2) then
        NTCS.HF.AddAffliction(character, "huskinfection", 1)
    end
end

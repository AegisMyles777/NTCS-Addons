local itemLoader = NTCS.ItemFunctionLoader(NTCS_Infections.Name)

Timer.Wait(function()
    -- Additional Hematology Identifiers
    NTCS_Infections.MoreHematologyDetectable = {
        "afampicillin",
        "afaugmentin",
        "afvancomycin",
        "afgentamicin",
        "afcotrim",
        "afimipenem",
        "afdextromethorphan",
        "afremdesivir",
        "afzincsupplement",
        "afceftazidime",
        "afcorticosteroids",
        "bloodinfectionlevel",
        "afascorbicacid",
    }

    -- Add the new hematology identifiers into the HematologyDetectable list
    for i = 1, #NTCS_Infections.MoreHematologyDetectable do
        NTCS.NTC.AddHematologyAffliction(NTCS_Infections.MoreHematologyDetectable[i])
    end

    -- Sampler Tool Item
    NTCS_Infections.CultureAnalyzer = function (d)
        local item = d.item
        local usingCharacter = d.user.Human
        local targetCharacter = d.target.Human
        local targetLimb = d.targetLimb
        
        local containedItem = item.OwnInventory.GetItemAt(0)

        if containedItem ~= nil then
            -- GiveItemPlusFunction calls this with (params, spawnedItem)
            local function postSpawnFunc(params, spawnedItem)
                if spawnedItem == nil or params == nil or params.condition == nil then return end
                spawnedItem.Condition = params.condition
            end

            if containedItem.HasTag("viraltest") then
                local params = {condition=100}
                local name = NTCS_Infections.GetCurrentVirus(targetCharacter)

                if name ~= nil then
                    local info = NTCS_Infections.Viruses[name]
                    NTCS.HF.GiveItemPlusFunction(info.samplename, usingCharacter, postSpawnFunc, params)
                else
                    NTCS.HF.GiveItemPlusFunction("emptyviralunk", usingCharacter, postSpawnFunc, params)
                end

                NTCS.HF.DMClient(NTCS.HF.CharacterToClient(usingCharacter),"Sampler tool\n\nSwab sample found.", Color(127,255,127,255))
            else
                local params = {condition=100}
                local name = nil
                local pus = NTCS.HF.GetAfflictionStrengthLimb(targetCharacter, targetLimb.type, "pusyellow", 0) + NTCS.HF.GetAfflictionStrengthLimb(targetCharacter, targetLimb.type, "pusgreen", 0)

                if pus > 0 then
                    name = NTCS_Infections.GetCurrentBacteria(targetCharacter, targetLimb.type)
                    NTCS.HF.DMClient(NTCS.HF.CharacterToClient(usingCharacter),"Sampler tool\n\nPus sample found.",Color(127,255,127,255))
                elseif NTCS.HF.HasAfflictionLimb(targetCharacter, "abscess", targetLimb.type, 0) then
                    name = NTCS_Infections.GetCurrentBacteria(targetCharacter, targetLimb.type)
                    NTCS.HF.AddAfflictionLimb(targetCharacter,"lacerations",targetLimb.type,4,usingCharacter)
                    NTCS.HF.DMClient(NTCS.HF.CharacterToClient(usingCharacter),"Sampler tool\n\nPus sample found.",Color(127,255,127,255))
                elseif NTCS.HF.HasAfflictionLimb(targetCharacter, "retractedskin", targetLimb.type, 0) then
                    name = NTCS_Infections.GetCurrentBacteria(targetCharacter, targetLimb.type)
                    NTCS.HF.AddAfflictionLimb(targetCharacter,"lacerations",targetLimb.type,8,usingCharacter)
                    NTCS.HF.DMClient(NTCS.HF.CharacterToClient(usingCharacter),"Sampler tool\n\nTissue sample found.",Color(127,255,127,255))
                else
                    name = NTCS_Infections.GetCurrentBacteriaBloodRandom(targetCharacter)
                    NTCS.HF.DMClient(NTCS.HF.CharacterToClient(usingCharacter),"Sampler tool\n\nBlood sample found.",Color(127,255,127,255))
                end

                if name ~= nil then
                    local info = NTCS_Infections.Bacterias[name]
                    NTCS.HF.GiveItemPlusFunction(info.samplename, usingCharacter, postSpawnFunc, params)
                else
                    NTCS.HF.GiveItemPlusFunction("emptytubeunk", usingCharacter, postSpawnFunc, params)
                end
            end

            NTCS.HF.RemoveItem(containedItem)
        else
            local string = "Sampler tool\nBloodwork readout:\n"
            local total = 0
            local infections = {}

            for key, info in pairs(NTCS_Infections.Bacterias) do
                local strength = NTCS.HF.GetAfflictionStrength(targetCharacter, info.bloodname, 0)

                if strength > 0 then
                    infections[key] = strength
                    total = total + strength
                end
            end

            if total <= 0 then
                string = string .. "\nNo bacterial presence in blood."
            else
                local bacteremia = targetCharacter.CharacterHealth.GetAffliction("bloodinfectionlevel")
                local bil = NTCS.HF.GetAfflictionStrength(targetCharacter, "bloodinfectionlevel", 0)
                if bacteremia ~= nil then string = string .. bacteremia.Prefab.Name.Value .. ": " .. NTCS.HF.Round(bil) .. "%" .. "\n" end
                for key, value in pairs(infections) do
                    local affliction = targetCharacter.CharacterHealth.GetAffliction(NTCS_Infections.Bacterias[key].bloodname)
                    string = string .. "\n" .. affliction.Prefab.Name.Value .. ": " .. NTCS.HF.Round((value / total) * 100) .. "%"
                end
            end

            --this is a stopgap solution to diagnosing pneumonia. will probably change in the future
            if NTCS.HF.GetAfflictionStrength(targetCharacter, "pneumonia", 0) > 0 then
                string = string .. "\n\nLung Biopsy Positive For:"

                local index = NTCS.HF.Round(NTCS.HF.GetAfflictionStrength(targetCharacter, "pneumoniabacteria", 0))
                if index > 0 then
                    -- Read the name from the prefab: the blood infection may already be cured
                    local info = NTCS_Infections.BacteriasIndex[index]
                    local prefab = info and AfflictionPrefab.Prefabs[info.bloodname]
                    if prefab ~= nil then string = string .. " " .. prefab.Name.Value end
                end

                index = NTCS.HF.Round(NTCS.HF.GetAfflictionStrength(targetCharacter, "pneumoniavirus", 0))
                if index > 0 then
                    local info = NTCS_Infections.VirusesIndex[index]
                    local prefab = info and AfflictionPrefab.Prefabs[info.name]
                    if prefab ~= nil then string = string .. " " .. prefab.Name.Value end
                end
            end

            NTCS.HF.DMClient(NTCS.HF.CharacterToClient(usingCharacter),string,Color(127,255,127,255))
        end
    end
        
    itemLoader:Register("cultureanalyzer", NTCS_Infections.CultureAnalyzer)

    -- Override the surgical saw so that an infected or necrotized limb is not dropped as an item during amputation.
    -- NTCS amputates on the saw use that finds sawedbones at 100; its own item drop only checks gangrene.
    NTCS_Infections.SawOverride = function(d)
        local usingCharacter = d.user.Human
        local targetCharacter = d.target.Human
        local targetLimb = d.targetLimb

        if targetLimb ~= nil then
            local limbtype = NTCS.HF.NormalizeLimbType(targetLimb.type)

            -- Same conditions as in NTCS
            if limbtype ~= LimbType.Torso
                and not NTCS.HF.HasAffliction(targetCharacter, "stasis", 0.1)
                and NTCS.HF.CanPerformSurgeryOn(targetCharacter)
                and NTCS.HF.HasAfflictionLimb(targetCharacter, "retractedskin", limbtype, 99)
                and NTCS.HF.GetSurgerySkillRequirementMet(usingCharacter, 50)
                and NTCS.HF.HasAfflictionLimb(targetCharacter, "sawedbones", limbtype, 100)
                and not NTCS.HF.LimbIsAmputated(targetCharacter, limbtype)
                and (NTCS.HF.HasAfflictionLimb(targetCharacter, "infectionlevel", limbtype, 20)
                    or NTCS.HF.HasAfflictionLimb(targetCharacter, "necfasc", limbtype, 1))
            then
                if limbtype == LimbType.Head then
                    local headwear = NTCS.HF.GetItemInHeadWear(targetCharacter)
                    if headwear ~= nil then headwear.Drop(targetCharacter, true) end
                end

                -- Amputate without generating the limb item
                NTCS.HF.AmputateLimb(targetCharacter, limbtype, usingCharacter)
                return
            end
        end

        itemLoader:CallPrevious("surgerysaw", d)
    end

    itemLoader:Override("surgerysaw", NTCS_Infections.SawOverride)

    --override scalpel function and add it so that it can debride necrotic tissue
    NTCS_Infections.ScalpelOverride = function(d)
        local item = d.item
        local usingCharacter = d.user.Human
        local targetCharacter = d.target.Human
        local targetLimb = d.targetLimb

        itemLoader:CallPrevious("advscalpel", d)

        local limbtype = NTCS.HF.NormalizeLimbType(targetLimb.type)

        if(NTCS.HF.HasAffliction(targetCharacter,"stasis",0.1)) then return end

        if not NTCS.HF.HasAfflictionLimb(targetCharacter, "necfasc", limbtype, 0) or not NTCS.HF.HasAfflictionLimb(targetCharacter,"retractedskin",limbtype,0.1) then
            return
        else
            local function healAfflictionGiveSkill(identifier,healamount,skillgain) 
                local affAmount = NTCS.HF.GetAfflictionStrengthLimb(targetCharacter,limbtype,identifier)
                local healedamount = math.min(affAmount,healamount)
                NTCS.HF.AddAfflictionLimb(targetCharacter,identifier,limbtype,-healamount,usingCharacter)
                
                if NTCS_SurgeryPlus ~= nil and NTCS.Config.Get("NTCS_SurgeryPlus_enableSurgerySkill",true) then 
                    NTCS.HF.GiveSkillScaled(usingCharacter,"surgery",healedamount*skillgain)
                else 
                    NTCS.HF.GiveSkillScaled(usingCharacter,"medical",healedamount*skillgain/2)
                end
            end

            if NTCS.HF.GetSkillRequirementMet(usingCharacter,"medical",50) then
                healAfflictionGiveSkill("necfasc", 5, 20)
                NTCS.HF.AddAfflictionLimb(targetCharacter,"lacerations",limbtype,8,usingCharacter)
            else
                healAfflictionGiveSkill("necfasc", 5, 20)
                NTCS.HF.AddAfflictionLimb(targetCharacter,"bleeding",limbtype,5,usingCharacter)
                NTCS.HF.AddAfflictionLimb(targetCharacter,"lacerations",limbtype,10,usingCharacter)
            end
            
            NTCS.HF.GiveItem(targetCharacter,"ntsfx_slash")
        end
    end

    itemLoader:Override("advscalpel", NTCS_Infections.ScalpelOverride)
end,1)
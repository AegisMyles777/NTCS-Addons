Hook.Add("NTNanApplyNanite", function(effect, deltaTime, item, targets, worldPosition, element)

    local id = element.GetAttributeString("id", "UNKNOWN")

    if id=="UNKNOWN" then
        local msg = "Error when giving nanites, items.xml is not configured properly !"
        print(msg)
        Game.SendMessage(msg, ChatMessageType.Server)
        return
    end

    local str = tonumber(element.GetAttributeString("amount", 2))

    for _,character in pairs(targets) do
        NTCS.HF.AddAffliction(character, id, str)
    end

end)
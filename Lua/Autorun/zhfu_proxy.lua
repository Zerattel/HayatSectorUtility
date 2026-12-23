-- Локальная утилита: выдать предмет в руку
local function ForceEquip(character, identifier)
    if not Entity.Spawner then return end

    local invSlot = InvSlotType.RightHand

    -- выкидываем, что уже в руке
    local previtem = character.Inventory.GetItemAt(invSlot)
    if previtem ~= nil then
        previtem.Drop(character, true)
    end

    -- создаём предмет и кладём в руку
    Timer.Wait(function()
        local prefab = ItemPrefab.GetItemPrefab(identifier)
        if not prefab then
            print("ForceEquip: prefab "..identifier.." не найден!")
            return
        end
        Entity.Spawner.AddItemToSpawnQueue(prefab, character.WorldPosition, nil, nil, function(newitem)
            if character.Inventory then
                character.Inventory.TryPutItem(newitem, nil, {invSlot})
                -- вот тут магия: активируем его
                newitem.Equip(character) 
                -- на всякий случай: триггерим Use как при поднятии
                newitem.Use(1.0, character)
            end
        end)
    end, 35)
end

-- Локальная утилита: убрать предмет
local function RemoveItem(item)
    if not Entity.Spawner then return end
    if item == nil or item.Removed then return end
    Entity.Spawner.AddEntityToRemoveQueue(item)
end

-- Чекбокс обработчик
local function resolveCharacter(owner)
    if not owner then return nil end
    if owner.Name and owner.Inventory then
        return owner -- игрок
    end
    if owner.Character then
        return owner.Character -- AICharacter
    end
    return nil
end

Hook.Add("zhfu_checkbox_toggle", "Zhfu_CheckboxHandler", function(effect, deltaTime, item, targets, worldPos, element)
    local state = element.GetAttributeString("custom", "unknown")

    local ch = nil
    if item and item.ParentInventory and item.ParentInventory.Owner then
        ch = resolveCharacter(item.ParentInventory.Owner)
    end

    if not ch then
        print("Zhfu: checkbox toggled -> " .. state .. " (no character)")
        return
    end

    print("Zhfu: checkbox toggled -> " .. state .. " by " .. ch.Name)

    if state == "on" then
        ForceEquip(ch, "zhfu-proxycontrol", "right")
    elseif state == "off" then
        for it in ch.Inventory.AllItems do
            if it.Prefab.Identifier.Value == "zhfu-proxycontrol" then
                RemoveItem(it)
            end
        end
    end
end)

-- находим Character из владельца
local function resolveCharacter(owner)
    if not owner then return nil end
    -- случай: сразу Character (у игрока)
    if owner.Inventory and owner.Name then
        return owner
    end
    -- случай: AICharacter (у бота)
    if owner.Character then
        return owner.Character
    end
    return nil
end

-- храним состояние чекбокса на персонажа
local proxyStates = {}

Hook.Add("zhfu_checkbox_toggle", "Zhfu_CheckboxHandler", function(effect, deltaTime, item, targets, worldPos, element)
    local state = element.GetAttributeString("custom", "unknown")

    local ch = nil
    if item and item.ParentInventory and item.ParentInventory.Owner then
        ch = resolveCharacter(item.ParentInventory.Owner)
    end
    if not ch then return end

    local prevState = proxyStates[ch.ID] or "off"
    if state == prevState then
        -- состояние не изменилось -> ничего не делаем
        return
    end

    proxyStates[ch.ID] = state
    print("Zhfu: checkbox switched " .. prevState .. " -> " .. state .. " by " .. ch.Name)

    if state == "on" then
        ForceEquip(ch, "zhfu-proxycontrol")
    elseif state == "off" then
        for it in ch.Inventory.AllItems do
            if it.Prefab.Identifier.Value == "zhfu-proxycontrol" then
                RemoveItem(it)
            end
        end
    end
end)

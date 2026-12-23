-- HSU refueling: only the host changes item condition. Game power / sound stays native.
local function authoritative()
    return SERVER or (CLIENT and not Game.IsMultiplayer)
end

local function getPump(item)
    if not item or item.Removed or item.Prefab.Identifier.Value ~= "fuelrefillstation" then return nil end
    return item.GetComponentString("LightComponent")
end

local function getPair(item)
    local inv = item.OwnInventory
    if not inv then return nil end
    local donor, receiver = inv.GetItemAt(0), inv.GetItemAt(1)
    if not donor or not receiver or donor.Removed or receiver.Removed then return nil end
    local source, target = donor.Prefab.Identifier.Value, receiver.Prefab.Identifier.Value
    local ratio, speed
    if source == "concentratedweldingfuelcanister" and
       (target == "concentratedweldingfueltank" or target == "weldingfueltank") then
        ratio, speed = 10, 20
    elseif source == "extinguisherfuelcanister" and target == "extinguisher" then
        ratio, speed = 5, 10
    else
        return nil
    end
    if donor.Condition <= 0 or receiver.Condition >= receiver.MaxCondition then return nil end
    return donor, receiver, ratio, speed
end

-- LightComponent implements native server-state serialization.
local insufficientPower = {}
local function setRunning(item, pump, running)
    insufficientPower[item.ID] = nil
    if pump.IsOn == running then return end
    pump.IsOn = running
    if SERVER and Game.IsMultiplayer then
        item.CreateServerEventString("LightComponent")
    end
end

Hook.Add("hsu_refill_toggle", "HSU.Refill.Toggle", function(effect, deltaTime, item)
    if not authoritative() then return end
    local pump = getPump(item)
    if not pump then return end
    if pump.IsOn then
        setRunning(item, pump, false)
    elseif item.Condition > 0 and getPair(item) then
        setRunning(item, pump, true)
    end
end)

Hook.Add("hsu_refill_tick", "HSU.Refill.Transfer", function(effect, deltaTime, item)
    if not authoritative() then return end
    local pump = getPump(item)
    if not pump or not pump.IsOn then return end
    local donor, receiver, ratio, speed = getPair(item)
    if item.Condition <= 0 or not donor then
        setRunning(item, pump, false)
        return
    end
    if pump.Voltage <= 0.5 then return end
    -- Clamp on both sides; no fuel is created or lost when either side reaches its limit.
    local missing = receiver.MaxCondition - receiver.Condition
    local amount = math.min(speed * math.max(0, deltaTime), missing, donor.Condition * ratio)
    if amount <= 0 then return end
    donor.Condition = math.max(0, donor.Condition - amount / ratio)
    receiver.Condition = math.min(receiver.MaxCondition, receiver.Condition + amount)
    if donor.Condition <= 0.00001 or receiver.Condition >= receiver.MaxCondition - 0.00001 then
        setRunning(item, pump, false)
    end
end)

Hook.Add("hsu_refill_watchdog", "HSU.Refill.Watchdog", function(effect, deltaTime, item)
    if not authoritative() then return end
    local pump = getPump(item)
    if not pump or not pump.IsOn then return end
    if item.Condition <= 0 or not getPair(item) then
        setRunning(item, pump, false)
        return
    end
    if pump.Voltage <= 0.5 then
        local elapsed = (insufficientPower[item.ID] or 0) + math.max(0, deltaTime)
        if elapsed >= 0.5 then
            setRunning(item, pump, false)
        else
            insufficientPower[item.ID] = elapsed
        end
    else
        insufficientPower[item.ID] = nil
    end
end)

Hook.Add("roundEnd", "HSU.Refill.Reset", function()
    insufficientPower = {}
end)

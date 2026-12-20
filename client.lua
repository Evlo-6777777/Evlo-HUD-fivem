local lastPayload = {}
local customHunger = HudCfg.DefaultHunger
local customThirst = HudCfg.DefaultThirst
local visible = true

local function clamp(val, min, max)
    if val < min then return min end
    if val > max then return max end
    return val
end

local function changed(a, b)
    for k, v in pairs(a) do
        if b[k] ~= v then
            return true
        end
    end
    return false
end

local function gameClock()
    return ('%02d:%02d'):format(GetClockHours(), GetClockMinutes())
end

RegisterNetEvent('aypo-hud:setNeeds', function(hunger, thirst)
    if hunger ~= nil then customHunger = clamp(math.floor(hunger), 0, 100) end
    if thirst ~= nil then customThirst = clamp(math.floor(thirst), 0, 100) end
end)

exports('SetVisible', function(state)
    visible = state == true
    SendNUIMessage({ action = 'toggle', show = visible })
end)

exports('SetNeeds', function(hunger, thirst)
    if hunger ~= nil then customHunger = clamp(math.floor(hunger), 0, 100) end
    if thirst ~= nil then customThirst = clamp(math.floor(thirst), 0, 100) end
end)

-- hide native health (1), armor (2), stamina (3), air (4)
CreateThread(function()
    if not HudCfg.HideNativeBars then return end
    while true do
        Wait(0)
        HideHudComponentThisFrame(1)
        HideHudComponentThisFrame(2)
        HideHudComponentThisFrame(3)
        HideHudComponentThisFrame(4)
        HideHudComponentThisFrame(6)
        HideHudComponentThisFrame(7)
        HideHudComponentThisFrame(8)
        HideHudComponentThisFrame(9)
    end
end)

CreateThread(function()
    local serverId = GetPlayerServerId(PlayerId())

    while true do
        Wait(HudCfg.TickMs)

        local hide = (HudCfg.HideWhenPaused and IsPauseMenuActive()) or not visible
        if hide then
            if lastPayload.show ~= false then
                lastPayload.show = false
                SendNUIMessage({ action = 'toggle', show = false })
            end
            goto continue
        end

        local ped = PlayerPedId()
        local maxHp = GetEntityMaxHealth(ped) - 100
        local hp = maxHp > 0 and ((GetEntityHealth(ped) - 100) / maxHp) * 100 or 0
        local armor = GetPedArmour(ped)
        local stamina = 100 - GetPlayerSprintStaminaRemaining(PlayerId())

        local payload = {
            show = true,
            id = serverId,
            time = gameClock(),
            showMeta = HudCfg.ShowIdAndTime,
            health = clamp(math.floor(hp + 0.5), 0, 100),
            armor = clamp(math.floor(armor + 0.5), 0, 100),
            stamina = clamp(math.floor(stamina + 0.5), 0, 100),
            hunger = customHunger,
            thirst = customThirst
        }

        if changed(payload, lastPayload) then
            lastPayload = payload
            SendNUIMessage({ action = 'update', data = payload })
        end

        ::continue::
    end
end)

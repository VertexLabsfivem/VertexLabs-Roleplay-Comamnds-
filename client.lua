local activeTexts = {}

RegisterNetEvent('vertexlabs-rpcommands:show3D', function(serverId, text, color)
    local player = GetPlayerFromServerId(serverId)

    if player == -1 then return end

    activeTexts[serverId] = {
        text = text,
        color = color or {255, 255, 255},
        expires = GetGameTimer() + Config.TextDisplayTime
    }
end)

local function DrawText3D(coords, text, color)
    local onScreen, x, y = World3dToScreen2d(coords.x, coords.y, coords.z)

    if not onScreen then return end

    SetTextScale(0.35, 0.35)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextColour(color[1], color[2], color[3], 255)
    SetTextOutline()
    SetTextCentre(true)
    SetTextEntry('STRING')
    AddTextComponentString(text)
    DrawText(x, y)
end

CreateThread(function()
    while true do
        Wait(0)

        local now = GetGameTimer()

        for serverId, data in pairs(activeTexts) do
            if now > data.expires then
                activeTexts[serverId] = nil
            else
                local player = GetPlayerFromServerId(serverId)

                if player ~= -1 then
                    local ped = GetPlayerPed(player)
                    local coords = GetEntityCoords(ped)

                    DrawText3D(coords + vector3(0.0, 0.0, 1.05), data.text, data.color)
                end
            end
        end
    end
end)

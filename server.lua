local function GetCharacterName(src)
    return GetPlayerName(src)
end

local function SendChat(target, title, message, color)
    TriggerClientEvent('chat:addMessage', target, {
        color = color or {255, 255, 255},
        args = {title, message}
    })
end

local function SendNearby(src, title, message, color)
    local srcPed = GetPlayerPed(src)
    local srcCoords = GetEntityCoords(srcPed)

    for _, player in pairs(GetPlayers()) do
        local target = tonumber(player)
        local targetPed = GetPlayerPed(target)
        local targetCoords = GetEntityCoords(targetPed)

        if #(srcCoords - targetCoords) <= Config.CommandDistance then
            SendChat(target, title, message, color)
        end
    end
end

local function JoinArgs(args)
    return table.concat(args, ' ')
end

RegisterCommand('me', function(src, args)
    if not Config.Commands.me then return end

    local msg = JoinArgs(args)
    if msg == '' then return end

    local name = GetCharacterName(src)
    SendNearby(src, '^6* ' .. name, msg, {180, 100, 255})

    if Config.Enable3DText then
        TriggerClientEvent('vertexlabs-rpcommands:show3D', -1, src, '* ' .. msg, {180, 100, 255})
    end
end, false)

RegisterCommand('do', function(src, args)
    if not Config.Commands.doCmd then return end

    local msg = JoinArgs(args)
    if msg == '' then return end

    local name = GetCharacterName(src)
    SendNearby(src, '^3[DO] ' .. name, msg, {255, 220, 80})

    if Config.Enable3DText then
        TriggerClientEvent('vertexlabs-rpcommands:show3D', -1, src, msg, {255, 220, 80})
    end
end, false)

RegisterCommand('ooc', function(src, args)
    if not Config.Commands.ooc then return end

    local msg = JoinArgs(args)
    if msg == '' then return end

    SendChat(-1, '^7[OOC] ' .. GetCharacterName(src), msg, {180, 180, 180})
end, false)

RegisterCommand('twt', function(src, args)
    if not Config.Commands.twt then return end

    local msg = JoinArgs(args)
    if msg == '' then return end

    SendChat(-1, '^5[Twitter] @' .. GetCharacterName(src), msg, {45, 170, 255})
end, false)

RegisterCommand('ad', function(src, args)
    if not Config.Commands.ad then return end

    local msg = JoinArgs(args)
    if msg == '' then return end

    SendChat(-1, '^2[Advertisement]', msg .. ' - ' .. GetCharacterName(src), {60, 255, 120})
end, false)

RegisterCommand('news', function(src, args)
    if not Config.Commands.news then return end

    local msg = JoinArgs(args)
    if msg == '' then return end

    SendChat(-1, '^3[News]', msg .. ' - ' .. GetCharacterName(src), {255, 200, 80})
end, false)

RegisterCommand('darkweb', function(src, args)
    if not Config.Commands.darkweb then return end

    local msg = JoinArgs(args)
    if msg == '' then return end

    SendChat(-1, '^1[DarkWeb]', msg, {255, 60, 60})
end, false)

RegisterCommand('911', function(src, args)
    if not Config.Commands.emergency911 then return end

    local msg = JoinArgs(args)
    if msg == '' then return end

    local coords = GetEntityCoords(GetPlayerPed(src))
    local location = ('X: %.1f, Y: %.1f'):format(coords.x, coords.y)

    SendChat(-1, '^1[911 CALL]', msg .. ' | Caller: ' .. GetCharacterName(src) .. ' | Location: ' .. location, {255, 50, 50})
end, false)

RegisterCommand('dispatch', function(src, args)
    if not Config.Commands.dispatch then return end

    local msg = JoinArgs(args)
    if msg == '' then return end

    SendChat(-1, '^4[Dispatch]', msg .. ' - ' .. GetCharacterName(src), {80, 150, 255})
end, false)

RegisterCommand('try', function(src, args)
    if not Config.Commands.try then return end

    local msg = JoinArgs(args)
    if msg == '' then return end

    local success = math.random(1, 2) == 1
    local result = success and '^2SUCCESS' or '^1FAILED'

    SendNearby(src, '^6[TRY] ' .. GetCharacterName(src), msg .. ' | ' .. result, {200, 120, 255})
end, false)

RegisterCommand('dice', function(src, args)
    if not Config.Commands.dice then return end

    local sides = tonumber(args[1]) or 6
    if sides < 2 then sides = 6 end

    local roll = math.random(1, sides)

    SendNearby(src, '^6[DICE] ' .. GetCharacterName(src), 'Rolled ' .. roll .. ' out of ' .. sides, {200, 120, 255})
end, false)

RegisterCommand('coinflip', function(src)
    if not Config.Commands.coinflip then return end

    local result = math.random(1, 2) == 1 and 'Heads' or 'Tails'

    SendNearby(src, '^6[COIN] ' .. GetCharacterName(src), result, {200, 120, 255})
end, false)

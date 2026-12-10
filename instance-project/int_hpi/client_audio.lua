local clinicInteriorId = 161794
local doorway = vector3(2362.7654, 2556.8154, 47.4322)
local mainRoom = joaat('mainroom')

CreateThread(function()
    local lastVolume, lastCutoff
    local lastSent = 0

    while true do
        local ped = PlayerPedId()
        local distance = #(GetEntityCoords(ped) - doorway)
        local interior = GetInteriorFromEntity(ped)
        local volume, cutoff = 0.0, 420.0

        if interior == clinicInteriorId and GetRoomKeyFromEntity(ped) == mainRoom then
            volume, cutoff = 0.08, 3200.0
        elseif (interior == 0 or interior == clinicInteriorId) and distance < 4.0 then
            volume = 0.012 * (1.0 - distance / 4.0) ^ 2
        end

        local now = GetGameTimer()
        if volume ~= lastVolume or cutoff ~= lastCutoff or (volume > 0 and now - lastSent > 1500) then
            SendNUIMessage({ clinicAudio = true, volume = volume, cutoff = cutoff })
            lastVolume, lastCutoff, lastSent = volume, cutoff, now
        end

        Wait(distance < 25.0 and 150 or 750)
    end
end)

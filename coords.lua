local showOverlay = false

local function getPlayerCoords()
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    local heading = GetEntityHeading(ped)
    return coords.x, coords.y, coords.z, heading
end

local function drawText(text, x, y, scale, r, g, b, a)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextScale(scale, scale)
    SetTextColour(r, g, b, a)
    SetTextDropShadow(0, 0, 0, 0, 255)
    SetTextEdge(1, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextEntry("STRING")
    AddTextComponentString(text)
    DrawText(x, y)
end

RegisterCommand("coords", function(source, args)
    local x, y, z, heading = getPlayerCoords()
    
    if args[1] == "vec3" then
        TriggerEvent('chat:addMessage', {
            color = {255, 255, 255},
            multiline = true,
            args = {"Coordinates", string.format("vector3(%.2f, %.2f, %.2f)", x, y, z)}
        })
    elseif args[1] == "vec4" then
        TriggerEvent('chat:addMessage', {
            color = {255, 255, 255},
            multiline = true,
            args = {"Coordinates", string.format("vector4(%.2f, %.2f, %.2f, %.2f)", x, y, z, heading)}
        })
    else
        TriggerEvent('chat:addMessage', {
            color = {255, 0, 0},
            multiline = true,
            args = {"Error", "Usage: /coords vec3 or /coords vec4"}
        })
    end
end, false)

RegisterCommand("togglecoords", function()
    showOverlay = not showOverlay
    TriggerEvent('chat:addMessage', {
        color = {0, 255, 0},
        multiline = true,
        args = {"Coordinates", showOverlay and "Overlay enabled" or "Overlay disabled"}
    })
end, false)

Citizen.CreateThread(function()
    while true do
        if showOverlay then
            local x, y, z, heading = getPlayerCoords()
            
            DrawRect(0.12, 0.08, 0.22, 0.12, 0, 0, 0, 150)
            DrawRect(0.12, 0.025, 0.22, 0.04, 0, 0, 0, 200)
            
            drawText("COORDINATES", 0.015, 0.008, 0.4, 255, 255, 255, 255)
            drawText(string.format("X: %.2f", x), 0.015, 0.035, 0.35, 255, 255, 255, 255)
            drawText(string.format("Y: %.2f", y), 0.015, 0.055, 0.35, 255, 255, 255, 255)
            drawText(string.format("Z: %.2f", z), 0.015, 0.075, 0.35, 255, 255, 255, 255)
            drawText(string.format("H: %.2f", heading), 0.015, 0.095, 0.35, 255, 255, 255, 255)
        end
        
        Citizen.Wait(0)
    end
end)

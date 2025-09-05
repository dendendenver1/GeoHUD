local showOverlay = false
local showVisualBall = false
local ballCoords = vector3(0, 0, 0)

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

RegisterCommand("copy", function(source, args)
    local x, y, z, heading = getPlayerCoords()
    local value = ""
    
    if args[1] == "x" then
        value = string.format("%.2f", x)
    elseif args[1] == "y" then
        value = string.format("%.2f", y)
    elseif args[1] == "z" then
        value = string.format("%.2f", z)
    elseif args[1] == "h" or args[1] == "heading" then
        value = string.format("%.2f", heading)
    else
        TriggerEvent('chat:addMessage', {
            color = {255, 0, 0},
            multiline = true,
            args = {"Error", "Usage: /copy x, /copy y, /copy z, or /copy h"}
        })
        return
    end
    
    TriggerEvent('chat:addMessage', {
        color = {0, 255, 0},
        multiline = true,
        args = {"Copied", value .. " copied to clipboard"}
    })
end, false)

RegisterCommand("togglecoords", function()
    showOverlay = not showOverlay
    TriggerEvent('chat:addMessage', {
        color = {0, 255, 0},
        multiline = true,
        args = {"Coordinates", showOverlay and "Overlay enabled" or "Overlay disabled"}
    })
end, false)

RegisterCommand("coordsvisual", function()
    showVisualBall = not showVisualBall
    TriggerEvent('chat:addMessage', {
        color = {0, 255, 0},
        multiline = true,
        args = {"Visual Coords", showVisualBall and "Visual ball enabled" or "Visual ball disabled"}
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
        
        if showVisualBall then
            local hit, coords, entity = GetCursorPosition()
            if hit then
                ballCoords = coords
                DrawMarker(28, coords.x, coords.y, coords.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.5, 0.5, 0.5, 255, 0, 0, 200, false, true, 2, false, nil, nil, false)
                
                DrawRect(0.12, 0.25, 0.22, 0.12, 0, 0, 0, 150)
                DrawRect(0.12, 0.195, 0.22, 0.04, 0, 0, 0, 200)
                
                drawText("CURSOR COORDS", 0.015, 0.178, 0.4, 255, 255, 255, 255)
                drawText(string.format("X: %.2f", coords.x), 0.015, 0.205, 0.35, 255, 255, 255, 255)
                drawText(string.format("Y: %.2f", coords.y), 0.015, 0.225, 0.35, 255, 255, 255, 255)
                drawText(string.format("Z: %.2f", coords.z), 0.015, 0.245, 0.35, 255, 255, 255, 255)
            end
        end
        
        Citizen.Wait(0)
    end
end)

function GetCursorPosition()
    local hit, coords, entity = ScreenToWorld(0.5, 0.5)
    return hit, coords, entity
end

function ScreenToWorld(screenX, screenY)
    local camCoord = GetGameplayCamCoord()
    local camRot = GetGameplayCamRot(0)
    local camForward = RotationToDirection(camRot)
    local distance = 1000.0
    local destination = vector3(
        camCoord.x + camForward.x * distance,
        camCoord.y + camForward.y * distance,
        camCoord.z + camForward.z * distance
    )
    local rayHandle = StartShapeTestRay(camCoord.x, camCoord.y, camCoord.z, destination.x, destination.y, destination.z, -1, PlayerPedId(), 0)
    local _, hit, endCoords, _, entity = GetShapeTestResult(rayHandle)
    return hit == 1, endCoords, entity
end

function RotationToDirection(rotation)
    local adjustedRotation = vector3(
        (math.pi / 180) * rotation.x,
        (math.pi / 180) * rotation.y,
        (math.pi / 180) * rotation.z
    )
    local direction = vector3(
        -math.sin(adjustedRotation.z) * math.abs(math.cos(adjustedRotation.x)),
        math.cos(adjustedRotation.z) * math.abs(math.cos(adjustedRotation.x)),
        math.sin(adjustedRotation.x)
    )
    return direction
end

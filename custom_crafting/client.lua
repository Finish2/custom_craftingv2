local function openCraftingMenu(locationName)
    local playerData = exports.qbx_core:GetPlayerData()
    local level = playerData.metadata['crafting_level'] or 0
    
    local menuOptions = {}
    
    for _, recipe in ipairs(Config.CraftingRecipes) do
        local isLocked = level < recipe.requiredLevel
        local requirementText = ""
        
       
        for _, req in ipairs(recipe.requiredItems) do
            local itemData = exports.ox_inventory:Search('count', req.item)
            local color = itemData >= req.quantity and "green" or "red"
            
            requirementText = requirementText .. string.format("\n- %d/%d %s", itemData, req.quantity, req.item)
        end

        table.insert(menuOptions, {
            title = recipe.name,
            description = "Level " .. recipe.requiredLevel .. " vereist" .. requirementText,
            disabled = isLocked,
            icon = isLocked and 'lock' or 'hammer',
            onSelect = function()
                
                TriggerEvent('crafting:client:selectQuantity', {
                    recipe = recipe.name, 
                    duration = recipe.craftDuration
                })
            end
        })
    end

    lib.registerContext({
        id = 'craft_menu',
        title = 'Werkplaats: ' .. locationName,
        options = menuOptions
    })
    lib.showContext('craft_menu')
end


local function startCrafting(data, quantity)
    if lib.progressBar({
        duration = data.duration * quantity,
        label = 'Crafting ' .. data.recipe .. ' x' .. quantity,
        useWhileDead = false,
        canCancel = true,
        disable = { car = true, move = true, combat = true },
        anim = { dict = 'mini@repair', clip = 'fixing_a_ped' },
    }) then 
        TriggerServerEvent('crafting:server:finishCraft', data.recipe, quantity)
    else 
        exports.qbx_core:Notify("Crafting geannuleerd", "error")
    end
end


RegisterNetEvent('crafting:client:selectQuantity', function(data)
    local input = lib.inputDialog('Hoeveelheid voor ' .. data.recipe, {
        {type = 'number', label = 'Aantal', min = 1, default = 1},
    })

    if not input then return end
    local quantity = tonumber(input[1])

    lib.callback('crafting:server:canCraft', false, function(canCraft)
        if canCraft then
            startCrafting(data, quantity)
        else
            exports.qbx_core:Notify("Je hebt niet alle spullen!", "error")
        end
    end, data.recipe, quantity)
end)


Citizen.CreateThread(function()
    for _, loc in ipairs(Config.CraftingLocations) do
        exports.ox_target:addSphereZone({
            coords = loc.coords,
            radius = loc.radius,
            options = {
                {
                    label = 'Werkplaats Openen',
                    icon = 'fas fa-hammer',
                    onSelect = function() openCraftingMenu(loc.name) end
                }
            }
        })
    end
end)
RegisterNetEvent('crafting:client:playCompleteSound', function()
    PlaySoundFrontend(-1, "Challenge_Unlocked", "HUD_AWARDS", 1)
end)
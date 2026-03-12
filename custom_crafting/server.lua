-- Check of de speler genoeg items heeft
lib.callback.register('crafting:server:canCraft', function(source, recipeName, quantity)
    local recipe = nil
    for _, r in ipairs(Config.CraftingRecipes) do
        if r.name == recipeName then recipe = r; break end
    end
    if not recipe then return false end

    for _, req in ipairs(recipe.requiredItems) do
        local count = exports.ox_inventory:GetItemCount(source, req.item)
        if count < (req.quantity * quantity) then return false end
    end
    return true
end)

-- Items afnemen en resultaat geven
RegisterNetEvent('crafting:server:finishCraft', function(recipeName, quantity)
    local src = source
    local player = exports.qbx_core:GetPlayer(src)
    local recipe = nil

    for _, r in ipairs(Config.CraftingRecipes) do
        if r.name == recipeName then recipe = r; break end
    end

    if not recipe or not player then return end

    -- Verwijder materialen
    for _, req in ipairs(recipe.requiredItems) do
        exports.ox_inventory:RemoveItem(src, req.item, req.quantity * quantity)
    end

    -- Geef item
    exports.ox_inventory:AddItem(src, recipe.result.item, recipe.result.quantity * quantity)
    
    -- XP en Leveling
    local currentXP = player.PlayerData.metadata['crafting_xp'] or 0
    local newXP = currentXP + (recipe.xpReward * quantity)
    player.Functions.SetMetaData('crafting_xp', newXP)

    for level = (player.PlayerData.metadata['crafting_level'] or 0) + 1, 50 do
        if Config.LevelXP[level] and newXP >= Config.LevelXP[level] then
            player.Functions.SetMetaData('crafting_level', level)
            exports.qbx_core:Notify(src, "Level Omhoog! Je bent nu level " .. level, "success")
        end
    end
end)
-- Admin commando om XP aan jezelf te geven
-- Gebruik: /givecraftxp [hoeveelheid]
lib.addCommand('givecraftxp', {
    help = 'Geef crafting XP aan jezelf (Admin)',
    params = {
        {
            name = 'amount',
            type = 'number',
            help = 'Hoeveelheid XP',
        },
    },
    restricted = 'group.admin' -- Alleen voor admins
}, function(source, args)
    local Player = exports.qbx_core:GetPlayer(source)
    if not Player then return end

    local addedXP = args.amount
    local currentXP = Player.PlayerData.metadata['crafting_xp'] or 0
    local newXP = currentXP + addedXP
    
    Player.Functions.SetMetaData('crafting_xp', newXP)
    exports.qbx_core:Notify(source, "Je hebt jezelf " .. addedXP .. " crafting XP gegeven.", "success")

    -- Check direct voor level up
    local currentLevel = Player.PlayerData.metadata['crafting_level'] or 0
    for level = currentLevel + 1, 50 do
        if Config.LevelXP[level] and newXP >= Config.LevelXP[level] then
            Player.Functions.SetMetaData('crafting_level', level)
            exports.qbx_core:Notify(source, "Je bent nu Crafting Level " .. level, "success")
        end
    end
end)

-- De finishCraft event met geluidstrigger
RegisterNetEvent('crafting:server:finishCraft', function(recipeName, quantity)
    local src = source
    local player = exports.qbx_core:GetPlayer(src)
    local recipe = nil

    for _, r in ipairs(Config.CraftingRecipes) do
        if r.name == recipeName then recipe = r; break end
    end

    if not recipe or not player then return end

    for _, req in ipairs(recipe.requiredItems) do
        exports.ox_inventory:RemoveItem(src, req.item, req.quantity * quantity)
    end

    exports.ox_inventory:AddItem(src, recipe.result.item, recipe.result.quantity * quantity)
    
    -- Geluid afspelen bij de speler (Frontend geluid van GTA)
    TriggerClientEvent('crafting:client:playCompleteSound', src)

    local currentXP = player.PlayerData.metadata['crafting_xp'] or 0
    local newXP = currentXP + (recipe.xpReward * quantity)
    player.Functions.SetMetaData('crafting_xp', newXP)

    for level = (player.PlayerData.metadata['crafting_level'] or 0) + 1, 50 do
        if Config.LevelXP[level] and newXP >= Config.LevelXP[level] then
            player.Functions.SetMetaData('crafting_level', level)
            exports.qbx_core:Notify(src, "Level Omhoog! Je bent nu level " .. level, "success")
        end
    end
end)
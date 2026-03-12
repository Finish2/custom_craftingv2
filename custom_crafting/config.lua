Config = {}

Config.CraftingLocations = {
    {
        name = "DeadZone",
        coords = vector3(-2131.391, 3285.488, 38.732),
        radius = 5.0
    },
}


Config.LevelXP = {}
for i = 1, 50 do
    Config.LevelXP[i] = i * 100 
end

Config.CraftingRecipes = {
    {
        name = "Lockpick",
        requiredLevel = 0,
        craftDuration = 5000, -- 5 seconden
        xpReward = 10, -- 10 XP per craft
        requiredItems = {
            {item = "metalscrap", quantity = 5},
            {item = "plastic", quantity = 3}
        },
        result = {item = "lockpick", quantity = 1}
    },
    {
        name = "Advanced Lockpick",
        requiredLevel = 0,
        craftDuration = 6000, -- 6 seconden
        xpReward = 15, -- 15 XP per craft
        requiredItems = {
            {item = "metalscrap", quantity = 8},
            {item = "steel", quantity = 4},
            {item = "lockpick", quantity = 1}
        },
        result = {item = "advancedlockpick", quantity = 1}
    },
    {
        name = "Repair Kit",
        requiredLevel = 0,
        craftDuration = 5000, -- 5 seconden
        xpReward = 12, -- 12 XP per craft
        requiredItems = {
            {item = "metalscrap", quantity = 6},
            {item = "steel", quantity = 3},
            {item = "rubber", quantity = 2}
        },
        result = {item = "repairkit", quantity = 1}
    },
    {
        name = "Bandage",
        requiredLevel = 0,
        craftDuration = 4000, -- 4 seconden
        xpReward = 8, -- 8 XP per craft
        requiredItems = {
            {item = "plastic", quantity = 20},
        },
        result = {item = "bandage", quantity = 2}
    },
    {
        name = "Handcuffs",
        requiredLevel = 5,
        craftDuration = 6000, -- 6 seconden
        xpReward = 20, -- 20 XP per craft
        requiredItems = {
            {item = "metalscrap", quantity = 10},
            {item = "steel", quantity = 5}
        },
        result = {item = "handcuffs", quantity = 1}
    },
    {
        name = "Duct Tape",
        requiredLevel = 10,
        craftDuration = 4000, -- 4 seconden
        xpReward = 12, -- 12 XP per craft
        requiredItems = {
            {item = "plastic", quantity = 5},
            {item = "rubber", quantity = 3}
        },
        result = {item = "ducttape", quantity = 1}
    },
    {
        name = "SNS Pistol",
        requiredLevel = 15,
        craftDuration = 8000, -- 8 seconden
        xpReward = 30, -- 30 XP per craft
        requiredItems = {
            {item = "metalscrap", quantity = 50},
            {item = "plastic", quantity = 30},
        },
        result = {item = "weapon_snspistol", quantity = 1}
    },
    {
        name = "Pistol",
        requiredLevel = 30,
        craftDuration = 10000, -- 10 seconden
        xpReward = 50, -- 50 XP per craft
        requiredItems = {
            {item = "metalscrap", quantity = 150},
            {item = "plastic", quantity = 155},
        },
        result = {item = "weapon_pistol", quantity = 1}
    },
    {
        name = "mirco-SMG",
        requiredLevel = 35,
        craftDuration = 12000, -- 12 seconden
        xpReward = 60, -- 60 XP per craft
        requiredItems = {
            {item = "metalscrap", quantity = 220},
            {item = "steel", quantity = 180},
        },
        result = {item = "weapon_microsmg", quantity = 1}
    },
      {
        name = "sticky",
        requiredLevel = 15,
        craftDuration = 12000, -- 12 seconden
        xpReward = 60, -- 60 XP per craft
        requiredItems = {
            {item = "iron", quantity = 100},
            {item = "plastic", quantity = 100},
            {item = "rubber", quantity = 100},
        },
        result = {item = "weapon_stickybomb", quantity = 1}
    },
    {
        name = "Assault Rifle",
        requiredLevel = 40,
        craftDuration = 15000, -- 15 seconden
        xpReward = 75, -- 75 XP per craft
        requiredItems = {
            {item = "metalscrap", quantity = 400},
            {item = "steel", quantity = 200},
        },
        result = {item = "weapon_assaultrifle", quantity = 1}
    },

}
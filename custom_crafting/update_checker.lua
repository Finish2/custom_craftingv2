local resourceName = GetCurrentResourceName()
local currentVersion = GetResourceMetadata(resourceName, 'version')
-- Deze URL kijkt direct in je manifest op de main branch
local githubManifestUrl = 'https://raw.githubusercontent.com/Finish2/custom_crafting/main/fxmanifest.lua'
local githubRepoUrl = 'https://github.com/Finish2/custom_crafting'

local function log(msg)
    print('^3[' .. resourceName .. ']^7 ' .. msg .. '^7')
end

Citizen.CreateThread(function()
    Citizen.Wait(5000) -- Wacht 5 seconden na opstarten

    PerformHttpRequest(githubManifestUrl, function(statusCode, response, headers)
        if statusCode == 200 then
            -- We zoeken naar de regel: version '1.2.3' of version "1.2.3"
            local latestVersion = response:match("version%s+['\"]([^'\"]+)['\"]")
            
            if latestVersion then
                if latestVersion ~= currentVersion then
                    print('^2--------------------------------------------------------------------^7')
                    log('UPDATE BESCHIKBAAR!')
                    log('Huidige versie: ^1' .. currentVersion .. '^7')
                    log('Nieuwe versie:  ^2' .. latestVersion .. '^7')
                    log('Download hier: ' .. githubRepoUrl)
                    print('^2--------------------------------------------------------------------^7')
                else
                    log('Je draait de nieuwste versie: ^2' .. currentVersion .. '^7')
                end
            else
                log('^1Fout: Kon geen versienummer vinden in de manifest op GitHub.^7')
            end
        else
            log('Update check mislukt. HTTP Status: ' .. statusCode .. ' (Check of je GitHub repo op Public staat)')
        end
    end, 'GET')
end)
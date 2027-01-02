-- [[ LOUIS HUB: SIMPLIFIED HYBRID LOADER ]]
-- AUTH: Louis | VERSION: 2.0 (FREE - DIRECT EXECUTION, NO SELECTOR)
-- UPDATE 2.0: Removed Free Lite from Timebomb Duels & Time Bomb AnkleBreak.
--             The remaining Free Max script now executes directly.

local Players = game:GetService("Players")
local LP = Players.LocalPlayer or Players.PlayerAdded:Wait()

local function SecureKick(msg)
    pcall(function() LP:Kick(msg) end)
end

-- [[ BASE GITHUB URLS ]]
-- Repo 1: gamerlatahzan-design | Repo 2: lucaricvoss-cell
local BASE_URLS = {
    "https://raw.githubusercontent.com/gamerlatahzan-design/SSLH-SourceCode-/refs/heads/main/",
    "https://raw.githubusercontent.com/lucaricvoss-cell/AKSNSNANA/refs/heads/main/"
}

-- [[ DATABASE MAPPING: ONE SCRIPT PER GAME, DIRECT EXECUTION ]]
local SupportedGames = {
    [11379739543] = {
        GameName = "Timebomb Duels Free Version",
        Name = "Timebomb Duels Max",
        ScriptURL = "SourceCodeTBDFreeMaxVersion.lua",
        Repo = 1
    },
    [98752102030179] = {
        GameName = "Timebomb Duels Free Version (Pro Server)",
        Name = "Timebomb Duels Max",
        ScriptURL = "SourceCodeTBDFreeMaxVersion.lua",
        Repo = 1
    },
    [100178831086674] = {
        GameName = "Time Bomb AnkleBreak Free Version",
        Name = "Time Bomb AnkleBreak Max",
        ScriptURL = "SourceCodeTBDFreeMaxVersion.lua",
        Repo = 1
    },
    [86473586185495] = {
        GameName = "Chop A Tree & Grow An Egg",
        Name = "CAT&GAE",
        ScriptURL = "LouisHub_ChopEgg_Free.lua",
        Repo = 2
    }, 
    [3623096087] = {
        GameName = "Muscle Legends",
        Name = "Muscle Legends",
        ScriptURL = "MuscleLegends_LouisHub.lua",
        Repo = 2
    }, 
    [2753915549] = {
        GameName = "Blox Fruit",
        Name = "Blox Fruit",
        ScriptURL = "BloxFruit_LouisHub.lua",
        Repo = 2
    },
    -- Murder Mystery 2 | Place ID: 142823291 | Universe (Game) ID: 66654135
    [142823291] = {
        GameName = "Murder Mystery 2",
        Name = "MM2",
        ScriptURL = "MM2_Hub_LouisHubUI.lua",
        Repo = 2
    }
}

-- Alias Universe ID MM2, biar tetap kedetect lewat game.GameId
SupportedGames[66654135] = SupportedGames[142823291]

local CurrentPlaceID = game.PlaceId
local CurrentUniverseID = game.GameId
local GameData = SupportedGames[CurrentPlaceID] or SupportedGames[CurrentUniverseID]

-- Map ID Validation & Fallback Logic (Method dikosongkan)
if not GameData then
    GameData = {
        GameName = "Universal",
        Name = "Universal",
        ScriptURL = ""
    }
end

-- [[ WHITELIST VERIFICATION (DISABLED) ]]
local function VerifyWhitelist()
    return true
end

-- [[ FETCH & EXECUTION ]]
local function ExecuteScript(scriptData)
    if not VerifyWhitelist() then
        return
    end

    if not scriptData or not scriptData.ScriptURL or scriptData.ScriptURL == "" then
        return
    end

    -- Urutan repo: repo utama script dulu, baru repo satunya buat fallback
    local orderedBases = {}
    local preferred = tonumber(scriptData.Repo) or 1

    if BASE_URLS[preferred] then
        table.insert(orderedBases, BASE_URLS[preferred])
    end

    for i, base in ipairs(BASE_URLS) do
        if i ~= preferred then
            table.insert(orderedBases, base)
        end
    end

    local mainFunc

    for attempt = 1, 3 do
        for _, base in ipairs(orderedBases) do
            local success, res = pcall(function()
                return game:HttpGet(base .. scriptData.ScriptURL .. "?cache=" .. math.random(1, 999999))
            end)

            if success and type(res) == "string" and res ~= "" and not res:match("^404") then
                local compileOk, fn = pcall(loadstring, res)

                if compileOk and type(fn) == "function" then
                    mainFunc = fn
                    warn("[LouisHub] Loaded", scriptData.Name, "from", base)
                    break
                end
            end
        end

        if mainFunc then
            break
        end

        if attempt < 3 then
            task.wait(1)
        end
    end

    if not mainFunc then
        SecureKick("LOUIS HUB: Failed to download script assets.")
        return
    end

    task.spawn(mainFunc)
end

-- [[ INITIALIZE: DIRECT EXECUTION, NO VERSION SELECTOR ]]
if GameData then
    ExecuteScript(GameData)
end

-- SETTINGS
local StatusURL = "https://raw.githubusercontent.com/ScriptBN/Optimumstatuscheaker/refs/heads/main/Optimum-APIcheaker.txt" -- change this
local KickMessage = "🔴Optimum Script Down🔴\n(Shutdown by the owner for maintenance, it will be back soon)"

-- SERVICES
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

-- FUNCTION: Check Status
local function checkStatus()
    local success, response = pcall(function()
        return HttpService:GetAsync(StatusURL)
    end)

    if success then
        response = string.lower(response)

        if string.find(response, "up") then
            return true
        else
            return false
        end
    else
        warn("Failed to check status")
        return false
    end
end

-- MAIN
if checkStatus() then
    print("🟢 Script is UP, executing...")

    -- PUT YOUR MAIN SCRIPT HERE
    loadstring(game:HttpGet("https://raw.githubusercontent.com/ScriptBN/ip-optimum/refs/heads/main/ip-noting.lua"))()

else
    warn("🔴 Script is DOWN")

    local player = Players.LocalPlayer or Players:GetPlayers()[1]
    if player then
        player:Kick(KickMessage)
    end
end

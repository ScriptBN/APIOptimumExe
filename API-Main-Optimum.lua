-- SETTINGS
local StatusURL = "https://raw.githubusercontent.com/ScriptBN/Optimumstatuscheaker/refs/heads/main/Optimum-APIcheaker.txt"
local KickMessage = "🔴 Optimum Script Down 🔴\n\n(Shutdown by the owner for maintenance, it will be back soon.)"

-- SERVICES
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- FUNCTION: Check Status
local function checkStatus()
    -- Using game:HttpGet instead of HttpService for executor compatibility
    local success, response = pcall(function()
        return game:HttpGet(StatusURL)
    end)

    if success and type(response) == "string" then
        response = string.lower(response)
        
        -- Check if the response contains "up"
        if string.find(response, "up") then
            return true
        end
    else
        warn("🔴 Failed to fetch status URL.")
    end
    
    -- Returns false if it fails or if "up" isn't found
    return false 
end

-- MAIN
if checkStatus() then
    print("🟢 Script is UP, executing...")

    -- Safely execute the main script so it doesn't break the environment if it errors
    local success, err = pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/ScriptBN/ip-optimum/refs/heads/main/ip-noting.lua"))()
    end)
    
    if not success then
        warn("🔴 Failed to execute the main script: " .. tostring(err))
    end

else
    warn("🔴 Script is DOWN. Kicking player...")

    -- Kick the local player securely
    if LocalPlayer then
        LocalPlayer:Kick(KickMessage)
    end
end


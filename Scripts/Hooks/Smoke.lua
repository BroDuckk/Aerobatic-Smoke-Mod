local ready = false

local function initialise(running)
    if ready then return end
    
    local load = package.loadlib("Smoke.dll", "luaopen_SmokeHook")
    if load then ready = load(getfenv(1), running) == true end
end

initialise(false)

if not ready then
    DCS.setUserCallbacks(
        {
            onSimulationStart = function() initialise(true) end,
            onSimulationFrame = function() initialise(true) end,
        }
    )
end
local Smoke = {
    Aircraft = {
        MassKg = 780,
        WingSpanM = 7.42,
        WingAreaM2 = 9.10,
        Model = "Shapes/Extra330SR.edm", -- Collision model for smoke collisions.
        Propeller = {
            Position = {2, 0, 0},
            DiameterM = 1.98,
            Wash = {
                IdleMPS = 6,
                FullMPS = 30,
                IdleRPM = 30,
            },
        },
    },

    Sources = {
        {
            Position = {0.258947, -0.713018, 0},
            Direction = {-24.7188, 0},
            Lifetime = 60,
            Density = 1,
            DyeColour = {255, 255, 255},
            DyeBleed = true,
            Carrier = {
                MassFlowKgS = 0.4,
                MomentumN = 32,
                RadiusM = 0.05,
            },
        },
    },
}

local initialise = package.loadlib("Smoke.dll", "luaopen_SmokeDevice")
if not initialise or not initialise(Smoke, ..., getfenv(1)) then return end
if ... == "api" or type(GetSelf) ~= "function" then return Smoke end

local dev = GetSelf()

dev:listen_command(10001)
dev:listen_command(10002)
dev:listen_command(10003)

function SetCommand(command, value)
    if command == 10001 then
        Smoke.Sources[1]:toggle()
    elseif command == 10002 then
        Smoke.Sources[1]:enabled(true)
    elseif command == 10003 then
        Smoke.Sources[1]:enabled(false)
    end
end

need_to_be_closed = false
return Smoke
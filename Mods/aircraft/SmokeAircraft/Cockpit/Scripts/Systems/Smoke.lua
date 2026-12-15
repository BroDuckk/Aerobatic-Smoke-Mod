-- This is your common jet smoke, conveniently tuned for the ED F-16 so your welcome viper guys.
-- Look at Smoke-ALL for descriptions I couldn't be bothered.

local Smoke = {
    Aircraft = {
        MassKg = 12000,
        WingSpanM = 9.96,
        WingAreaM2 = 27.87,
        WingPosition = {-2, .1, 0},
    },

    Sources = {
        {
            Position = {-7.1, 0.1, -0.2},
            Direction = {0, 0},
            Lifetime = 60,
            Density = 1,
            DyeColour = {255, 255, 255},
            DyeBleed = true,
            Carrier = {
                MassFlowKgS = 122.4,
                MomentumN = 76000,
                RadiusM = 0.55,

                Burner = {
                    Position = {-6.003, 0.261, 0},
                    Direction = {0, 0}, LengthM = 12,
                    TemperatureK = 1800,
                },
            },
        },
    },
}

local initialise = package.loadlib("Smoke.dll", "luaopen_SmokeDevice")
if not initialise or not initialise(Smoke, ..., getfenv(1)) then return end
if ... == "api" or type(GetSelf) ~= "function" then return Smoke end

local dev = GetSelf()
make_default_activity(0.01)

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

function update()
    Smoke.Sources[1]:setAfterburner(get_aircraft_draw_argument_value(29))
end

need_to_be_closed = false
return Smoke
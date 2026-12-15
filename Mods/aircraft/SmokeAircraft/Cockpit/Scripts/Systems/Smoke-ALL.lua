-- I recommend using the other preset files for the actual values as these are a bit over the place.
-- This lua is meant to show you all the avalible features, and the other files have your more realistic quantity of values.

local Smoke = {
    Aircraft = {
        MassKg = 5000, -- Aircraft Weight - Kilograms.
        WingSpanM = 9.39, -- Aircraft Wingspan - Metres.
        WingAreaM2 = 16.69, -- Aircraft Wing Area - Metres Squared.
        WingPosition = {-0.82880, -0.10608, 0}, -- Aircraft Wing Centroid - Metres: Forward/Aft, Up/Down, Left/Right.
        --Model = "Shapes/Collision.edm", -- Collision model for smoke.

        Propeller = {
            Position = {0, 0, 0}, -- Propeller Position - Metres: Forward/Aft, Up/Down, Left/Right.
            Direction = {0,0}, -- Spinner Pitch / Yaw - Degrees.
            DiameterM = 2, -- Blade Diameter - Metres.

            --PowerKW = 235, -- Engine shaft power - kilowatts.
            --ThrustN = 2650, -- Propeller Thrust

            Wash = { -- Basic Propwash (Can be removed provided EFM input PropellerThrustN or PropwashMPS).
                IdleMPS = 6, -- Static propwash at idle RPM - Metres Per Second.
                FullMPS = 30, -- Static propwash at full RPM - Metres Per Second.
                IdleRPM = 30, -- Idle RPM Percentage.
            },
        },
    },

    Sources = {
        { -- White
            Position = {-5.20426, 0.21536, 0}, -- Metres: Forward/Aft, Up/Down, Left/Right.
            Direction = {1.5044, 0}, -- Pitch / yaw degrees from aft; positive = up/right.
            Density = 1, -- 1 = default strength; 0 = no visible emission.
            DyeColour = {255, 255, 255},
            DyeBleed = true, -- Blend dye changes; false switches immediately.
            Lifetime = 60, -- Maximum age in seconds, fades before removal.

            -- NozzleFlowLPM = 9.46, -- Flow at initial NozzlePressurePSI - Litres Per Minute
            -- OilFlowLPM = 9.46, -- Smoke Oil Flowrate - Litres Per Minute.
            -- NozzlePressurePSI = 80, -- Nozzle Pressure - PSI.

            Carrier = { -- Exhaust gas flow.
                MassFlowKgS = 43.1, -- Exhaust-gas mass flow - Kilograms Per Second.
                ThrustN = 23131, -- Net thrust - Newtons.
                RadiusM = 0.2476, -- Engine exhaust radius - Metres.
                EngineDriven = true, -- Exhaust flow follows engine RPM.

                Burner = {
                    Position = {0,0,0}, -- Engine exhaust position - Metres: Forward/Aft, Up/Down, Left/Right.
                    Direction = {0,0},-- Pitch / Yaw from aft - Degrees.
                    LengthM = 4, -- Exhaust plume length - Metres.
                    TemperatureK = 1800, -- Exhaust plume temperature - Kelvin.
                }
            },

            -- Param Handles:

            -- A note, you can't set an input output loop because that makes no sense,
            -- so if you for some reason want the same input and output param handle, use a different name.
            Inputs = { -- Adjust parameters directly from a param handle.
                -- Enabled = "PARAM_SMOKE1_ENABLED",
                -- Density = "PARAM_SMOKE1_DENSITY",
                -- NozzleFlowLPM = "PARAM_SMOKE1_NOZZLE_FLOW_LPM",
                -- OilFlowLPM = "PARAM_SMOKE1_OIL_FLOW_LPM",
                -- NozzlePressurePSI = "PARAM_SMOKE1_NOZZLE_PRESSURE_PSI",
                -- Afterburner = "PARAM_SMOKE1_AFTERBURNER",
                -- ThrustN = "PARAM_SMOKE1_THRUST_N",
                -- PropellerThrustN = "PARAM_SMOKE1_PROPELLER_THRUST_N",
                -- PropwashMPS = "PARAM_SMOKE1_PROPWASH_MPS",
            },

            Outputs = { -- Output param handles for other interface.
                -- Enabled = "PARAM_SMOKE1_ENABLED",
                -- Density = "PARAM_SMOKE1_DENSITY",
                -- NozzleFlowLPM = "PARAM_SMOKE1_NOZZLE_FLOW_LPM",
                -- OilFlowLPM = "PARAM_SMOKE1_OIL_FLOW_LPM",
                -- NozzlePressurePSI = "PARAM_SMOKE1_NOZZLE_PRESSURE_PSI",
                -- Afterburner = "PARAM_SMOKE1_AFTERBURNER",
                -- ExitSpeedMPS = "PARAM_SMOKE1_EXIT_SPEED_MPS",
                -- PropwashMPS = "PARAM_SMOKE1_PROPWASH_MPS",
                -- Burn = "PARAM_SMOKE1_BURN",
            },
        },
        { -- Red
            Position = {-5.20426, 0.21536, 0},
            Direction = {1.5044, 0},
            Density = 1,
            DyeColour = {215, 15, 35},
            DyeBleed = true, -- Blend dye changes; false switches immediately.
            Lifetime = 60,
            
            Carrier = {MassFlowKgS = 43.1, ThrustN = 23131, RadiusM = 0.2476},
        },
        { -- Blue
            Position = {-5.20426, 0.21536, 0},
            Direction = {1.5044, 0},
            Density = 1,
            DyeColour = {15, 105, 235},
            DyeBleed = true, -- Blend dye changes; false switches immediately.
            Lifetime = 60,
            
            Carrier = {MassFlowKgS = 43.1, ThrustN = 23131, RadiusM = 0.2476},
        },
    },
}

local initialise = package.loadlib("Smoke.dll", "luaopen_SmokeDevice")
if not initialise or not initialise(Smoke, ..., getfenv(1)) then return end
if ... == "api" or type(GetSelf) ~= "function" then return Smoke end

local dev = GetSelf()

local update_time_step = 0.01
make_default_activity(update_time_step)

function post_initialize()
    local Source1 = Smoke.Sources[1]:getState()
end

dev:listen_command(10001)
dev:listen_command(10002)
dev:listen_command(10003)

function SetCommand(command,value)
    if command == 10001 then
        Smoke.Sources[1]:toggle()
    elseif command == 10002 then
        Smoke.Sources[2]:toggle()
    elseif command == 10003 then
        Smoke.Sources[3]:toggle()
    end
end

--[[ Change State Example:

In this example binds are as follows:
10001 = Smoke On/Off
10002 = White
10003 = Blue

function SetCommand(command,value)
    local Source1 = Smoke.Sources[1]:getState()
    if not Source1 then return end

    if command == 10001 then
        Smoke.Sources[1]:toggle()
    elseif command == 10002 then
        Source1.DyeColour = {255, 255, 255}
    elseif command == 10003 then
        Source1.DyeColour = {15, 105, 235}
    end
end

]]

function update()
    local Source1 = Smoke.Sources[1]:getState()

    if Source1 then
        local Enabled           = Source1.Enabled -- True / False
        local Density           = Source1.Density -- 0 - 1.5
        local DyeColour         = Source1.DyeColour

        local NozzleFlowLPM     = Source1.NozzleFlowLPM -- Flow at initial NozzlePressurePSI - Litres Per Minute.
        local OilFlowLPM        = Source1.OilFlowLPM -- Smoke Oil Flowrate - Litres Per Minute.
        local NozzlePressurePSI = Source1.NozzlePressurePSI -- Nozzle Pressure - PSI.

        local ExitSpeedMPS      = Source1.ExitSpeedMPS -- Initial Smoke Plume Speed - Metres Per Second.
        local PropwashMPS       = Source1.PropwashMPS -- Propwash Airflow Speed - Metres Per Second.

        local Afterburner = Source1.Afterburner -- Afterburner 0 - 1.
        local Burn = Source1.Burn -- Ratio of smoke burn 0 - 1.
    end
end

need_to_be_closed = false

return Smoke
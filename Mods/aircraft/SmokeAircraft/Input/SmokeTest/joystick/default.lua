local res = external_profile("Config/Input/Aircrafts/base_joystick_binding.lua")

join(res.keyCommands,{
})

join(res.axisCommands,{
})

-- Smoke commands.
join(res.keyCommands, {
    {down = 10001, name = _("Smoke Toggle"), category = _("Smoke")},
    {down = 10002, name = _("Smoke On"), category = _("Smoke")},
    {down = 10003, name = _("Smoke Off"), category = _("Smoke")},
})

return res
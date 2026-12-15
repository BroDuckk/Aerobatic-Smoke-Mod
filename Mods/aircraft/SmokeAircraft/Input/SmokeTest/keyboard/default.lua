local res = external_profile("Config/Input/Aircrafts/base_keyboard_binding.lua")

join(res.keyCommands,{
})

-- Smoke commands.
join(res.keyCommands, {
    {down = 10001, name = _("Smoke Toggle"), category = _("Smoke")},
    {down = 10002, name = _("Smoke On"), category = _("Smoke")},
    {down = 10003, name = _("Smoke Off"), category = _("Smoke")},
})

return res
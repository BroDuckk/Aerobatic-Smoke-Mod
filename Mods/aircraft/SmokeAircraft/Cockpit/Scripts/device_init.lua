mount_vfs_texture_archives("Bazar/Textures/AvionicsCommon")

dofile(LockOn_Options.script_path.."devices.lua")

layoutGeometry = {}

MainPanel = {"ccMainPanel", LockOn_Options.script_path .. "mainpanel_init.lua"}
attributes = {"support_for_cws",}
---------------------------------------------
creators = {}
creators[devices.Smoke] = {'avLuaDevice', LockOn_Options.script_path .. 'Systems/Smoke.lua'} -- Smoke Device.

indicators = {}
---------------------------------------------
dofile(LockOn_Options.common_script_path.."KNEEBOARD/declare_kneeboard_device.lua")
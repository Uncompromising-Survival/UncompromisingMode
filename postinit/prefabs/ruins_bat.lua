local env = env
GLOBAL.setfenv(1, GLOBAL)
------------------------------------------------------------------------------------------

-- AXE This file was shortened. If I can help it, I put wathom-specific postinits inside of init_wathom for ease of standalone.
-- I couldn't find a good way to do that with multitool_axe_pickaxe, unfortunately.

env.AddPrefabPostInit("ruins_bat", function(inst)
    if not TheWorld.ismastersim then
        return
    end

    -- Note to random buff - does more damage vs lunar aligned, similar to glass cutter
    inst:AddComponent("damagetypebonus")
    inst.components.damagetypebonus:AddBonus("lunar_aligned", inst, 1 + 17 / 59)
end)

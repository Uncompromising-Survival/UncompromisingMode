local env = env
GLOBAL.setfenv(1, GLOBAL)
-----------------------------------------------------------------
-- Make a Pick changes....
require("map/rooms/forest/challengespawner")

-- Veteran's Curse skull man
if UM_CONFIG.VETCURSE == "default" then
    env.AddTaskPreInit("Make a pick", function(task)
        task.room_choices["veteranshrine"] = 1
    end)
end

-- Wixie goofy aaa
if UM_CONFIG.WIXIE_WALTER then
    env.AddTaskSetPreInitAny(function(tasksetdata)
        if tasksetdata.location ~= "forest" then return end -- HF only spawns on Surface
        table.insert(tasksetdata.required_prefabs, "wixie_wardrobe") -- Make sure wixie appears.
        table.insert(tasksetdata.required_prefabs, "wixie_clock")
        table.insert(tasksetdata.required_prefabs, "wixie_piano")
        table.insert(tasksetdata.required_prefabs, "charles_t_horse")
    end)

    env.AddTaskPreInit("Make a pick", function(task)
        task.room_choices["wixie_puzzlearea"] = 1
    end)
end

-- Island Adventures Compatibility
env.AddTaskSetPreInit("shipwrecked", function(tasksetdata)
    -- Starter Biome Changes
    local IA_SPAWN_TASKS = { "HomeIslandVerySmall", "HomeIslandSmall", "HomeIslandSmallBoon", "HomeIslandSingleTree", "HomeIslandMed", "HomeIslandLarge", "HomeIslandLargeBoon" }
    for k, v in ipairs(IA_SPAWN_TASKS) do
        env.AddTaskPreInit(v, function(task)
            if UM_CONFIG.WIXIE_WALTER then
                task.room_choices["wixie_puzzlearea_ia"] = 1
            end
            if UM_CONFIG.VETCURSE == "default" then
                task.room_choices["veteranshrine_ia"] = 1
            end
        end)
    end
    --IA compat for tornadoes.
    env.AddRoomPreInit("OceanMedium", function(room) room.contents.countprefabs = {siren_teaser_picker = 3} end)
end)
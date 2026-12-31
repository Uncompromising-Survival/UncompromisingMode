if GetModConfigData("hoodedforest") then               -- Lock Everything Behind the Mod Config
    GLOBAL.require("map/rooms/forest/gianttreesrooms") -- just in case

    AddTaskSetPreInitAny(function(tasksetdata)
        if tasksetdata.location ~= "forest" then return end -- HF only spawns on Surface
    
        table.insert(tasksetdata.required_prefabs, "widowwebspawner")
    end)

    -- We need to make these more consistent in their appearance.
    --[[["HoodedTown"] = function() return math.random(0, 1) end,
    ["HFHolidays"] = function() return math.random(0, 1) end,
    ["RoseGarden"] = function() return math.random(0, 1) end,]]

    -- Giant Trees (Hooded Forest) replaces the "Forest hunters" task. In DST layman's speak this is the moonbase forest with the single mactusk camp.
    AddTaskPreInit("Forest hunters", function(task)

        -- AXE Needed to change the order and amounts of each room.
        
        GLOBAL.require("map/rooms/forest/gianttreesrooms")
        -- Room Redux
        task.level_set_piece_blocker = true
        task.entrance_room = "GiantTreesEntrance"
        task.room_choices = {
            ["RockyWalrusGiantTrees"] = 1,
            ["GiantTrees"] = 1, --2
            ["FoxGathering"] = 1,
            ["SpideryGiantTrees"] = 1,
            ["WalrusGiantTrees"] = 1,
            ["WalrusSavanna"] = 1,
            ["OldGrowth"] = 2, --3
            ["OldGrowthInfested"] = 1,
            ["OldBase"] = 1,   
                   
            
        }
        task.room_bg = GLOBAL.WORLD_TILES.HOODEDFOREST
        task.background_room = "BGGiantTrees"
    end)


    -- AXE Tried to make sure I didn't modify this when merging. Though this must be a recent change. level_setpiece_blocker has historically worked.
    
    -- Setpiece adjustments
    local target_task = "Forest hunters"
    local remove_setpiece_list = { "ResurrectionStone", "WormholeGrass", "CaveEntrance", "MooseNest" } -- Ensure these setpieces cannot spawn in hooded forest, they aren't prevented by level_set_piece_blocker
    AddTaskSetPreInitAny(function(tasksetdata)
        if tasksetdata.location ~= "forest" then return end -- HF only spawns on Surface

        if not table.contains(tasksetdata.tasks, "Forest hunters") then return end

        for _, name in ipairs(remove_setpiece_list) do
            local setpiece = tasksetdata.set_pieces[name]
            if setpiece then
                for i, task in ipairs(setpiece.tasks) do
                    if task == target_task then
                        table.remove(setpiece.tasks, i)
                    end
                end
            end
        end
    end)

    -- [IA Compatibility] --
    -- [Create New Giant Trees IA Task] --
    AddTask("GiantTrees_IA", {
        locks = { LOCKS.ISLAND2, LOCKS.ISLAND3 },
        keys_given = { KEYS.ISLAND3, KEYS.ISLAND4 },
        --region_id = "hoodedforest",
        entrance_room = "HoodedEntrance",
        --level_set_piece_blocker = true,
        room_choices = {
            ["SpideryGiantTrees"] = 1,
            ["GiantTrees"] = 1,
            ["RoseGarden"] = 1,
            --["RoadGiantTrees"] = 1,
            --["WalrusGiantTrees"] = 1,
            --["MoonBaseGiantTrees"] = 1,
            --["ShroomInfestedGiantTrees"] = 1,

            ["FoxGathering"] = 1,
            ["SpideryGiantTrees"] = 1,

            ["FoxGathering"] = 1,
            ["HoodedTown"] = 1,
            ["HFHolidays"] = 1,
            --["QuestionableDecisions"] = 1,
        },
        room_bg = WORLD_TILES.HOODEDFOREST,
        background_room = "BGGiantTrees",
        room_tags = { "hoodedcanopy" },
        colour = { r = .1, g = .1, b = .1, a = 1 }
    })

    AddTaskSetPreInit("shipwrecked", function(tasksetdata)
        -- IA Giant Trees
        if GetModConfigData("hoodedforest") then
            table.insert(tasksetdata.tasks, "GiantTrees_IA")
            table.insert(tasksetdata.required_prefabs, "widowwebspawner")
        end
    end)

    -- AXE 50/50 for the position in worldgen to be swapped between great plains and hooded forest
    if math.random() > 0.5 then
        AddTaskPreInit("Forest hunters", function(task)
            task.locks = {LOCKS.ROCKS,LOCKS.BASIC_COMBAT,LOCKS.TIER1}
            task.keys_given = {KEYS.MEAT,KEYS.POOP,KEYS.WOOL,KEYS.GRASS,KEYS.TIER2}
        end)

        AddTaskPreInit("Great Plains", function(task)
            task.locks = {LOCKS.ADVANCED_COMBAT,LOCKS.MONSTERS_DEFEATED,LOCKS.TIER3}
            task.keys_given = {KEYS.WALRUS,KEYS.TIER4}
        end)
    end

end



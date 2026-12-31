-- Magma Cave Worldgen Code

-- Load new rooms for the magma caves
GLOBAL.require("map/rooms/caves/rockswampregions")

local Layouts = GLOBAL.require("map/layouts").Layouts
local StaticLayout = GLOBAL.require("map/static_layout")
-- AXE Leaving this commented line for myself when I add the setpiece for the entrance
--Layouts["cave_exit_magmabiome"] = StaticLayout.Get("map/static_layouts/cave_exit_magmabiome")

--if GetModConfigData("rockswamp") then

    -- Remove the cave swamp optional tasks if the worldgen chose it as an optional task
	AddTaskSetPreInitAny(function(tasksetdata)
		if tasksetdata.location ~= "cave" then
			return
		end
		local caveswamp_task 
		for i,task in ipairs(tasksetdata.optionaltasks) do
			if task == "SwampySinkhole" then
				caveswamp_task = i
			end
		end
		if caveswamp_task then
			table.remove(tasksetdata.optionaltasks,caveswamp_task)
		end
	end)
	AddTaskSetPreInitAny(function(tasksetdata)
		if tasksetdata.location ~= "cave" then
			return
		end
		local caveswamp_task 
		for i,task in ipairs(tasksetdata.optionaltasks) do
			if task == "CaveSwamp" then
				caveswamp_task = i
			end
		end
		if caveswamp_task then
			table.remove(tasksetdata.optionaltasks,caveswamp_task)
		end
	end)
    
    AddTask("RockSwamp", { -- Marble Playground
        locks={ LOCKS.MOONMUSH },
        keys_given={ KEYS.CAVE, KEYS.SWAMP, KEYS.TIER4 },
		entrance_room = "Entombed_Entrance",
        room_choices = {
            ["Entombed_SinkholeSwamp"] = 1, -- Introductory room, only boulders and regular swamp content, no enemies	
            ["Entombed_DarkSwamp"] = 1,  -- Begin showing entombed things in this dark room
            --["Entombed_TentacleMud"] = 1, -- Almost guaranteeed tentacles, but has some of the old mud lightbulb setpieces
            ["Entombed_TentaclesAndTrees"] = 1, -- Tentacles with evergreens instead of lightbulbs
            ["Entombed_Flooded"] = 1, -- At the back, show off the entombed merms
			["Entombed_Drop"] = 1, -- Waterfall that drops the player from the grotto into the marble swamp
        },
        background_room = "Entombed_Residual",
        room_bg = WORLD_TILES.MARSH,
        colour={r=0.7,g=0.1,b=0.6,a=0.9},
		required_prefabs = {"um_rockswamp_pillar","um_grotto_whirlpool_drop"}, -- Ensure the entrance setpiece spawns
    })
    AddTaskSetPreInitAny(function(tasksetdata)
        if tasksetdata.location ~= "cave" then
            return
        end
        -- Add the new underground swamp to the guaranteed list of tasks
        table.insert(tasksetdata.tasks, "RockSwamp")
    end)
--end
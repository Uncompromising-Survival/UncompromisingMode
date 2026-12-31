if not GetModConfigData("gemology") then return end

GLOBAL.require("map/rooms/caves/gemology")
local Layouts = GLOBAL.require ("map/layouts").Layouts
local StaticLayout = GLOBAL.require ("map/static_layout")
-- AXE These are the problem
AddTaskPreInit("RedForest", function(task)
    task.room_choices={
        ["RedMushForest"] = 1,
        ["RedSpiderForest"] = 1,
        ["RedMushPillars"] = 1,
        ["StalagmiteForest"] = 1,
        ["SpillagmiteMeadow"] = 1,
        ["PitRoom"] = 1,
		
		["RedMushForest_Petrified"] = 1,
		["RedSpiderForest_Petrified"] = 1,
    }
end)

AddTaskPreInit("GreenForest", function(task)
    task.room_choices={
        ["GreenMushForest"] = 1,
        ["GreenMushPonds"] = 1,
        ["GreenMushSinkhole"] = 1,
        ["GreenMushMeadow"] = 1,
        ["GreenMushRabbits"] = 1,
        ["GreenMushNoise"] = 1,
        ["PitRoom"] = 1,
		
		["GreenMushForest_Petrified"] = 1,
		["GreenMushRabbits_Petrified"] = 1,
    }
end)

AddTaskPreInit("BlueForest", function(task)
    task.room_choices={
        ["BlueMushForest"] = 1,
        ["BlueMushMeadow"] = 1,
        ["BlueSpiderForest"] = 1,
        ["DropperDesolation"] = 1,
		
		["BlueMushForest_Petrified"] = 1,
		["BlueSpiderForest_Petrified"] = 1,
    }
end)

Layouts["um_mcrusk1"] = StaticLayout.Get("map/static_layouts/um_mcrusk1")
AddRoom("McRusk_Rocky", {
    colour={r=0.7,g=0.7,b=0.7,a=0.9},
    value = WORLD_TILES.CAVE_NOISE,
    tags = {"Hutch_Fishbowl"},
    contents =  {
        distributepercent = .15,
        distributeprefabs=
        {
            rock_flintless = 1.0,
            rock_flintless_med = 1.0,
            rock_flintless_low = 1.0,
            pillar_cave_flintless = 1.2,
            slurtlehole = 0.5,
        },
        countstaticlayouts={
            ["um_mcrusk1"]=1,
        },
    }
})

AddRoom("McRusk_MixedMush", {
    colour={r=1.0,g=1.0,b=1.0,a=0.9},
    value = WORLD_TILES.FUNGUS_NOISE,
    tags = {"Hutch_Fishbowl"},
    contents =  {
        distributepercent = .4,
        distributeprefabs=
        {
            mushtree_medium = 6.0,
            mushtree_tall = 6.0,
            mushtree_small = 6.0,
            red_mushroom = 0.5,
            green_mushroom = 0.5,
            blue_mushroom = 0.5,

            flower_cave = 0.2,
            flower_cave_double = 0.1,
            flower_cave_triple = 0.1,
        },
        countstaticlayouts={
            ["um_mcrusk1"]=1,
        },
    }
})

AddRoom("McRusk_Spilagmites", {
    colour={r=0.4,g=0.4,b=0.4,a=0.9},
    value = WORLD_TILES.UNDERROCK,
    tags = {"Hutch_Fishbowl"},
    type = GLOBAL.NODE_TYPE.Room,
    contents =  {
        distributepercent = .35,
        distributeprefabs=
        {
            stalagmite = 0.35,
            stalagmite_med = 0.1,
            stalagmite_low = 0.05,
            pillar_cave = 0.1,
            pillar_stalactite = 0.1,
        },
        countstaticlayouts={
            ["um_mcrusk1"]=1,
        },
    }
})

AddRoom("McRusk_Entombed", {
    colour={r=0.4,g=0.1,b=0.6,a=0.9},
    value = WORLD_TILES.UM_ROCKSWAMP,
    tags = {"Hutch_Fishbowl"},
    contents =  {
        distributepercent = .3,
        distributeprefabs=
        {
            reeds = 1,
            um_rockswamp_merm = 0.05,
            um_rockswamp_reeds = 0.1,
            cavelight = 0.1,
            cavelight_small = 0.1,
            cavelight_tiny = 0.1,
            um_rockswamp_stalactite = 0.1,
        },
        countprefabs = 
        {
            mermhouse = 1,
            spiderden = 1,
        },
        countstaticlayouts={
            ["um_mcrusk1"]=1,
        },
    }
})

AddRoom("McRusk_Rocky", {
    colour={r=0.7,g=0.7,b=0.7,a=0.9},
    value = WORLD_TILES.CAVE_NOISE,
    tags = {"Hutch_Fishbowl"},
    contents =  {
        distributepercent = .15,
        distributeprefabs=
        {
            rock_flintless = 1.0,
            rock_flintless_med = 1.0,
            rock_flintless_low = 1.0,
            pillar_cave_flintless = 1.2,
            slurtlehole = 0.5,
        },
        countstaticlayouts={
            ["um_mcrusk1"]=1,
        },
    }
})

-- McRusk Lairs
local mushroom_tasks = {"RedForest","GreenForest"}
local mushroom_task = mushroom_tasks[math.random(1,#mushroom_tasks)]
local mc_tasks = {mushroom_task,"RockSwamp","SpillagmiteCaverns","RockyLand"}
local mc_rooms = {"McRusk_MixedMush","McRusk_Entombed","McRusk_Spilagmites","McRusk_Rocky"}
for i,v in ipairs(mc_tasks) do
    AddTaskPreInit(v, 
    function(task) 
        task.room_choices[mc_rooms[i]] = 1
        if not task.required_prefabs then task.required_prefabs = {} end
        table.insert(task.required_prefabs,"um_mcrusk_townportal")
    end)
end

--AXE Makeover the ruins entrance, firstly get rid of sparse optional tasks
AddTaskSetPreInitAny(function(tasksetdata)
	if tasksetdata.location ~= "caves" then
		return
	end

    --AXE Guarantee that the ruins will be as branched as possible...
	for i,task in ipairs(tasksetdata.optionaltasks) do
		if task == "Residential2" then
			table.remove(tasksetdata.optionaltasks,i)
		end
	end	
	for i,task in ipairs(tasksetdata.optionaltasks) do
		if task == "Residential3" then
			table.remove(tasksetdata.optionaltasks,i)
		end
	end
    table.insert(tasks,"Residential2")
end)



AddTaskPreInit("LichenLand", function(task)
    task.room_choices = {
        ["LichenLandMONKEY"] = function() return 1 + math.random(GLOBAL.SIZE_VARIATION) end, -- AXE Significantly reduce the amount of monkeys in the lichen biome task
        ["LichenLandHub"] = 1,
    }
    --task.hub_room = "LichenLandHub"
    task.entrance_room = "LichenLand"
end)

local residentials = {"","2","3"} --AXE Note that the first Residential biome isn't called Residential1.
for i,v in ipairs(residentials) do
	AddTaskPreInit("Residential"..v, function(task)
		task.room_choices["Vacant"] = 5 -- AXE Constistently a lot of monkeys...
	end)
end

local add_rocks_rooms = {"LichenLand","Vacant"}
for i,v in ipairs(add_rocks_rooms) do
    AddRoomPreInit(v, function(room) -- red\
        room.contents.distributeprefabs["um_slimestone_rock_gemless"] = 0.08
    end)
end

-- AXE These tasks aren't added to the worldgen anywhere.
-- Fungal Noise Forest 
AddTask("FungalNoiseForest_Petrified",{
    locks={ LOCKS.CAVE, LOCKS.TIER3, LOCKS.ROCKY },
    keys_given={ KEYS.CAVE, KEYS.TIER4, KEYS.ENTRANCE_OUTER },
    room_choices={
        ["FungusNoiseForest"] = 2,
        ["RedMushForest"] = 1,
        ["BlueMushForest"] = 1,
        ["GreenMushForest"] = 1,
        ["PitRoom"] = 2,
		["McRusk_MixedMush"] = 1, 
		["FungusNoiseForest_Petrified"] = 1,
    },
    background_room="FungusNoiseMeadow",
    room_bg=WORLD_TILES.FUNGUS,
    colour={r=0.0,g=0.5,b=1.0,a=0.9},
})

-- Fungal Noise Meadow
AddTask("FungalNoiseMeadow_Petrified",{
    locks={ LOCKS.CAVE, LOCKS.TIER3, LOCKS.BATS },
    keys_given={ KEYS.CAVE, KEYS.TIER4, KEYS.ENTRANCE_OUTER },
    room_choices={
        ["FungusNoiseMeadow"] = 1,
        ["SpillagmiteMeadow"] = 1,
        ["BlueMushMeadow"] = 1,
        ["GreenMushMeadow"] = 1,
        ["PitRoom"] = 2,
		
		["FungusNoiseMeadow_Petrified"] = 2,
    },
    background_room="FungusNoiseMeadow",
    room_bg=WORLD_TILES.FUNGUS,
    colour={r=0.0,g=0.5,b=0.8,a=0.9},
})

-- Bats
local batrooms = {"BatCave","BattyCave","FernyBatCave","BGBatCaveRoom"}

for i,v in ipairs(batrooms) do
	AddRoomPreInit(v, function(room) -- red
		room.contents.countprefabs = {
			um_guano_rock_gemless = function() return math.random(3,6) end,
			um_guano_rock = function() return math.random(1,2) end,
			um_guano_rain_node = 1,
		} -- normally doesn't have countprefabs in this room
	end)
end

-- Rocky
local rockyrooms = {"RockyPlains","RockyHatchingGrounds"}

for i,v in ipairs(rockyrooms) do
	AddRoomPreInit(v, function(room) -- red
        if not room.contents.countprefabs then
		    room.contents.countprefabs = {
                um_rocklobster_rock = function() return math.random(3,5) end,
            }
        else
            room.contents.countprefabs.um_rocklobster_rock = function() return math.random(3,5) end
        end
	end)
end


-- AXE Add more rockys to the other stalagmite task. These need *both* rocky and um_rocklobster_rock added
local bonus_rockyrooms = {"StalagmitesAndLights","ThuleciteDebris"} -- These generate once each in the spilagmitecaverns
for i,v in ipairs(bonus_rockyrooms) do
	AddRoomPreInit(v, function(room) -- red
        if not room.contents.countprefabs then
		    room.contents.countprefabs = {
                um_rocklobster_rock = function() return math.random(3,5) end,
                rocky = function() return math.random(3,5) end,
            }
        else
            room.contents.countprefabs.um_rocklobster_rock = function() return math.random(3,5) end
            room.contents.countprefabs.rocky = function() return math.random(3,5) end
        end
	end)
end



local function shuffle(arr)
	for i = 1, #arr - 1 do
		local j = math.random(i, #arr)
		arr[i], arr[j] = arr[j], arr[i]
	end
	return arr
end

local entrance_tasks = {}

for i = 1,10 do
	table.insert(entrance_tasks,i)
end

entrance_tasks = shuffle(entrance_tasks)

for i = 1,math.random(3,5) do
	AddTaskPreInit("CaveExitTask"..entrance_tasks[i], function(task)
		task.room_choices={
            ["CaveExitRoom"] = 1,
            ["AnimalHoles"] = 1,
        } --AXE redefining room_choices removes the old room combination in favor of the one that we add here to keep from adding a ton of new rooms.
	end)
end

local startrooms = {
    "RabbitArea",
    "RabbitTown",
    "RabbitSinkhole",
    "SpiderIncursion",
    "SinkholeForest",
    "SinkholeCopses",
    "SinkholeOasis",
    "GrasslandSinkhole",
    "GreenMushSinkhole",
    "GreenMushRabbits",
}

for i,v in ipairs(startrooms) do
	AddRoomPreInit(v, function(room)
		room.contents.distributeprefabs.um_sinkmound_rock = 0.01
		room.contents.distributeprefabs.um_sinkmound_rock_gemless = 0.25
	end)
end

-- AXE Toying with modifying the mosaic mushroom forest. It's not a required task so I've been hesitant
--[[
AddTaskSetPreInitAny(function(tasksetdata)
    if tasksetdata.location ~= "cave" then
        return
    end

    -- Remove first fungal task
    local mush_task 
    for i,task in ipairs(tasksetdata.optionaltasks) do
        if task == "FungalNoiseForest" then
            mush_task = i
        end
    end
    if mush_task then
        table.remove(tasksetdata.optionaltasks,mush_task)
    end

    -- Remove second fungal task
    local mush_task 
    for i,task in ipairs(tasksetdata.optionaltasks) do
        if task == "FungalNoiseMeadow" then
            mush_task = i
        end
    end
    if mush_task then
        table.remove(tasksetdata.optionaltasks,mush_task)
    end

end)]]
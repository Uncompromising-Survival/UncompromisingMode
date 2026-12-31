require "map/room_functions"

local Layouts = require("map/layouts").Layouts
local StaticLayout = require("map/static_layout")
Layouts["um_marblegates"] = StaticLayout.Get("map/static_layouts/um_marblegates",
	{
			start_mask = PLACE_MASK.IGNORE_IMPASSABLE_BARREN_RESERVED,
			fill_mask = PLACE_MASK.IGNORE_IMPASSABLE_BARREN_RESERVED,
			layout_position = LAYOUT_POSITION.CENTER,
	})

AddRoom("Entombed_Entrance", {
    colour={r=0.4,g=0.1,b=0.6,a=0.9},
    value = WORLD_TILES.UM_ROCKSWAMP,
    tags = {"Hutch_Fishbowl"},
    contents =  {
        countstaticlayouts={
            ["um_marblegates"]=1,
        },
        distributepercent = .25,
        distributeprefabs=
        {
            
            um_rockswamp_reeds = 1,
            um_rockswamp_rock = 0.5,
            cavelight = 0.5,
            cavelight_small = 0.5,
            cavelight_tiny = 0.5,
            mushtree_tall = 0.5,
            blue_mushroom = 0.3,
            um_rockswamp_stalactite = 0.1,
        },
    }
})

-- Relatively safe! But looking strange.
AddRoom("Entombed_SinkholeSwamp", {
    colour={r=0.4,g=0.1,b=0.6,a=0.9},
    value = WORLD_TILES.UM_ROCKSWAMP,
    tags = {"Hutch_Fishbowl"},
    contents =  {
        distributepercent = .25,
        distributeprefabs=
        {
            
            reeds = 0.5,
            um_rockswamp_reeds = 1,
            marsh_bush = 1.5,
            marsh_tree = 0.2,
            um_rockswamp_rock = 0.5,
            cavelight = 0.2,
            um_rockswamp_stalactite = 0.1,
        },
    }
})

-- Dark swamp
AddRoom("Entombed_DarkSwamp", {
    colour={r=0.4,g=0.1,b=0.6,a=0.9},
    value = WORLD_TILES.UM_ROCKSWAMP_LIGHTFLOODED,
    random_node_entrance_weight = 0,
    tags = {"Hutch_Fishbowl"},
    contents =  {
        distributepercent = .25,
        distributeprefabs=
        {
            tentacle = 0.5,
            um_rockswamp_reeds = 1,
            marsh_bush = 0.6,
            um_rockswamp_egg = 0.02,
            um_rockswamp_rock = 0.5,
            cavelight_tiny = 0.5,
            reeds = 1,
            um_rockswamp_stalactite = 0.1,
        },
        countstaticlayouts={
            ["Mudlights"]=6,
        },
    }
})

-- Higher number of angry tentacles
AddRoom("Entombed_TentacleMud", {
    colour={r=0.4,g=0.1,b=0.6,a=0.9},
    random_node_entrance_weight = 0,
    value = WORLD_TILES.UM_ROCKSWAMP_LIGHTFLOODED,
    tags = {"Hutch_Fishbowl"},
    contents =  {
        countstaticlayouts={
            ["Mudlights"]=6,
        },
        distributepercent = .25,
        distributeprefabs=
        {
            um_tentacle_rocks_statue = 0.6,
            marsh_bush = 1.5,
            reeds = 0.5,
            um_rockswamp_reeds = 1,
            um_rockswamp_egg = 0.05,
            um_rockswamp_rock = 0.5,
            cavelight_small = 0.5,
            um_rockswamp_stalactite = 0.1,
        },
    }
})

-- Evergreens show up, still a lot of tentacles
AddRoom("Entombed_TentaclesAndTrees", {
    colour={r=0.4,g=0.1,b=0.6,a=0.9},
    value = WORLD_TILES.UM_ROCKSWAMP_LIGHTFLOODED,
    random_node_entrance_weight = 0,
    tags = {"Hutch_Fishbowl"},
    contents =  {
        countstaticlayouts={
            ["EvergreenSinkhole"]=3,
        },
        distributepercent = .25,
        distributeprefabs=
        {
            um_tentacle_rocks_statue = 0.6,
            reeds = 0.5,
            tentacle = 1,
            marsh_bush = 0.7,
            marsh_tree = 0.6,
            um_rockswamp_egg = 0.2,
            um_rockswamp_merm = 0.2,
            cavelight_small = 0.4,
            um_rockswamp_stalactite = 0.1,
            green_mushroom = 0.5,
        },
    }
})

Layouts["um_grotto_whirlpool_drop"] = StaticLayout.Get("map/static_layouts/um_grotto_whirlpool_drop")
Layouts["um_grotto_whirlpool_drop"].ground_types = ROCKSWAMP_GROUND_TYPES
AddRoom("Entombed_Drop", {
    colour={r=0.4,g=0.1,b=0.6,a=0.9},
    value = WORLD_TILES.UM_ROCKSWAMP_FLOODED,
    random_node_entrance_weight = 0,
    tags = {"Hutch_Fishbowl"},
    contents =  {
        countstaticlayouts={
            ["um_grotto_whirlpool_drop"]=1,
        },
        distributepercent = .25,
        distributeprefabs=
        {
            um_tentacle_rocks_statue = 0.6,
            reeds = 0.5,
            marsh_bush = 0.7,
            marsh_tree = 0.6,
            um_rockswamp_egg = 1,
            cavelight_small = 0.4,
            um_rockswamp_stalactite = 0.1,
            green_mushroom = 1,
            riceplant = 0.25,
        },
    }
})

-- Merms here!
AddRoom("Entombed_Flooded", {
    colour={r=0.4,g=0.1,b=0.6,a=0.9},
    value = WORLD_TILES.UM_ROCKSWAMP_FLOODED,
    random_node_entrance_weight = 0,
    tags = {"Hutch_Fishbowl"},
    contents =  {
        distributepercent = .25,
        distributeprefabs=
        {
            reeds = 0.5,
            riceplant = 0.25,
            um_rockswamp_merm = 0.2,
            um_rockswamp_reeds = 0.7,
            cavelight = 0.4,
            um_rockswamp_stalactite = 0.1,
            red_mushroom = 0.5,
            um_tentacle_rocks_statue = 0.6,
        },
    }
})

-- Merms here!
AddRoom("Entombed_Residual", {
    colour={r=0.4,g=0.1,b=0.6,a=0.9},
    value = WORLD_TILES.UM_ROCKSWAMP_FLOODED,
    random_node_entrance_weight = 0,
    tags = {"Hutch_Fishbowl"},
    contents =  {
        distributepercent = .25,
        distributeprefabs=
        {
            reeds = 0.5,
            um_rockswamp_merm = 0.05,
            um_rockswamp_reeds = 0.1,
            cavelight = 0.1,
            cavelight_small = 0.1,
            cavelight_tiny = 0.1,
            um_rockswamp_stalactite = 0.1,
            um_tentacle_rocks_statue = 0.6,
            riceplant = 0.25,
        },
        countprefabs = 
        {
            mermhouse = function() return math.random(1,2) end,
            spiderden = function() return math.random(1,2) end,
        }
    }
})
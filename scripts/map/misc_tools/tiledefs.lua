AddTile("HOODEDFOREST", -- tile_name 1
    "LAND",             -- tile_range 2
    {
        -- tile_data 3
        ground_name = "hoodedmoss",
    }, {
        -- ground_tile_def 4 -- Looking for the atlas here, which is hoodedmoss.xml
        name = "hoodedmoss",
        noise_texture = "noise_hoodedmoss",
        runsound = "dontstarve/movement/walk_grass",
        walksound = "dontstarve/movement/walk_grass",
        snowsound = "dontstarve/movement/run_snow",
        mudsound = "dontstarve/movement/run_mud",
        colors = GROUND_OCEAN_COLOR
    }, {
        -- minimap_tile_def 5
        name = "hoodedmoss",
        noise_texture = "mini_noise_hoodedmoss.tex"
    }, {
        -- turf_def 6
        name = "hoodedmoss",
        anim = "hoodedmoss",
        bank_build = "hfturf"
    })

AddTile("ANCIENTHOODEDFOREST",
    "LAND",
    {
        ground_name = "ancienthoodedturf"
    }, {
        name = "ancienthoodedturf",
        noise_texture = "noise_jungle",
        runsound = "dontstarve/movement/walk_grass",
        walksound = "dontstarve/movement/walk_grass",
        snowsound = "dontstarve/movement/run_snow",
        mudsound = "dontstarve/movement/run_mud",
        colors = GROUND_OCEAN_COLOR
    }, {
        name = "ancienthoodedturf.tex",
        atlas = "ancienthoodedturf.xml",
        noise_texture = "mini_noise_jungle.tex"
    }, {
        name = "ancienthoodedturf",
        anim = "ancienthoodedturf",
        bank_build = "hfturf"
    })

AddTile("HOODEDFOREST_FOLIAGE", -- tile_name 1
    "LAND",                     -- tile_range 2
    {
        -- tile_data 3
        ground_name = "hoodedfoliage",
    }, {
        -- ground_tile_def 4 -- Looking for the atlas here, which is hoodedmoss.xml
        name = "grass", -- From Grass
        noise_texture = "ground_noise_hoodedfoliage",
        runsound = "dontstarve/movement/walk_grass",
        walksound = "dontstarve/movement/walk_grass",
        snowsound = "dontstarve/movement/run_snow",
        mudsound = "dontstarve/movement/run_mud",
        colors = GROUND_OCEAN_COLOR,
        --cannotbedug = false
    }, {
        -- minimap_tile_def 5
        name = "map_edge",
        noise_texture = "mini_grass_noise",
    }, {
        -- turf_def 6
        name = "hoodedfoliage",
        anim = "hoodedfoliage",
        bank_build = "hfturf"
    })

AddTile("HOODEDFOREST_FOLIAGE_DARK", -- tile_name 1
    "LAND",                          -- tile_range 2
    {
        -- tile_data 3
        ground_name = "hoodedfoliage",
    }, {
        -- ground_tile_def 4 -- Looking for the atlas here, which is hoodedmoss.xml
        name = "forest", -- From Forest
        noise_texture = "ground_noise_hoodedfoliage",
        runsound = "dontstarve/movement/walk_grass",
        walksound = "dontstarve/movement/walk_grass",
        snowsound = "dontstarve/movement/run_snow",
        mudsound = "dontstarve/movement/run_mud",
        colors = GROUND_OCEAN_COLOR
    }, {
        -- minimap_tile_def 5
        name = "map_edge",
        noise_texture = "mini_forest_noise",
    }, {
        -- turf_def 6
        name = "hoodedfoliage_dark",
        anim = "hoodedfoliage_dark",
        bank_build = "hfturf"
    })

AddTile("UM_FLOODWATER",
    "LAND",
    {
        ground_name = "um_floodwater",
    }, {
        name = "um_floodwater",
        noise_texture = "noise_um_floodwater",
        runsound = "dontstarve/movement/run_marsh",
        walksound = "dontstarve/movement/walk_marsh",
        snowsound = "dontstarve/movement/run_marsh",
        mudsound = "dontstarve/movement/run_marsh",
        colors = GROUND_OCEAN_COLOR,
        nogroundoverlays = true,
        ocean_depth = "SHALLOW",
        cannotbedug = true
    }, {
        name = "map_edge",
        noise_texture = "mini_noise_um_floodwater"
    })

AddTile("UM_FLOODWATER_GROTTO",
    "LAND",
    {
        ground_name = "um_floodwater",
    }, {
        name = "tile_invisible",
        noise_texture = "ground_invisible",
        runsound = "dontstarve/movement/run_marsh",
        walksound = "dontstarve/movement/walk_marsh",
        snowsound = "dontstarve/movement/run_marsh",
        mudsound = "dontstarve/movement/run_marsh",
        colors = GROUND_OCEAN_COLOR,
        nogroundoverlays = true,
        ocean_depth = "SHALLOW",
        cannotbedug = true
    }, {
        name = "map_edge",
        noise_texture = "Ground_noise_moon_fungus_flooded_mini"
    })

AddTile("UM_FLOODWATER_MARSH",
    "LAND",
    {
        ground_name = "um_floodwater",
    }, {
        name = "um_floodwater",
        noise_texture = "Ground_noise_moon_fungus_flooded",
        runsound = "dontstarve/movement/run_marsh",
        walksound = "dontstarve/movement/walk_marsh",
        snowsound = "dontstarve/movement/run_marsh",
        mudsound = "dontstarve/movement/run_marsh",
        colors = GROUND_OCEAN_COLOR,
        nogroundoverlays = true,
        ocean_depth = "SHALLOW",
        cannotbedug = true
    }, {
        name = "map_edge",
        noise_texture = "Ground_noise_moon_fungus_flooded_mini"
    })


AddTile("UM_FLOODWATER_BROILING",
    "LAND",
    {
        ground_name = "um_floodwater",
    }, {
        name = "um_floodwater",
        noise_texture = "Ground_noise_broiling_flooded",
        runsound = "dontstarve/movement/run_marsh",
        walksound = "dontstarve/movement/walk_marsh",
        snowsound = "dontstarve/movement/run_marsh",
        mudsound = "dontstarve/movement/run_marsh",
        colors = GROUND_OCEAN_COLOR,
        ocean_depth = "SHALLOW",
        nogroundoverlays = true,
        cannotbedug = true
    }, {
        name = "map_edge",
        noise_texture = "Ground_noise_moon_fungus_flooded_mini"
    })




-- Boiling Fields tiles
AddTile("UM_HOTSPRING_GRASS", -- tile_name 1
    "LAND",                   -- tile_range 2
    {
        -- tile_data 3
        ground_name = "UM_HOTSPRING_GRASS", -- <-- xenomeadow
    }, {
        -- ground_tile_def 4
        name = "yellowgrass", -- <-- xenomeadow
        noise_texture = "um_hotspring_grass.tex",
        runsound = "dontstarve/movement/run_mud",
        walksound = "dontstarve/movement/run_mud",
        snowsound = "dontstarve/movement/run_ice",
        mudsound = "dontstarve/movement/run_mud",
        colors = GROUND_OCEAN_COLOR
    }, {
        -- minimap_tile_def 5
        name = "yellowgrass",
        noise_texture = "mini_um_hotspring_grass.tex"
    }, {
        -- turf_def 6
        name = "um_hotspring_grass",
        anim = "um_hotspring_grass",
        bank_build = "hfturf"
    })

AddTile("UM_HOTSPRING_WHITEROCK", -- tile_name 1
    "LAND",                       -- tile_range 2
    {
        -- tile_data 3
        ground_name = "UM_HOTSPRING_WHITEROCK",
    }, {
        -- ground_tile_def 4
        name = "rocky_yellow",
        noise_texture = "um_hotspring_whiterock.tex",
        runsound = "dontstarve/movement/run_dirt",
        walksound = "dontstarve/movement/walk_dirt",
        snowsound = "dontstarve/movement/run_ice",
        mudsound = "dontstarve/movement/run_mud",
        colors = GROUND_OCEAN_COLOR
    }, {
        -- minimap_tile_def 5
        name = "rocky_yellow",
        noise_texture = "mini_um_hotspring_whiterock.tex"
    }, {
        -- turf_def 6
        name = "um_hotspring_whiterock",
        anim = "um_hotspring_whiterock",
        bank_build = "hfturf"
    })

AddTile("UM_HOTSPRING_YELLOWROCK", -- tile_name 1
    "LAND",                        -- tile_range 2
    {
        -- tile_data 3
        ground_name = "UM_HOTSPRING_YELLOWROCK",
    }, {
        -- ground_tile_def 4
        name = "rocky_yellow",
        noise_texture = "um_hotspring_yellowrock.tex",
        runsound = "dontstarve/movement/run_dirt",
        walksound = "dontstarve/movement/walk_dirt",
        snowsound = "dontstarve/movement/run_ice",
        mudsound = "dontstarve/movement/run_mud",
        colors = GROUND_OCEAN_COLOR
    }, {
        -- minimap_tile_def 5
        name = "rocky_yellow",
        noise_texture = "mini_um_hotspring_yellowrock.tex"
    }, {
        -- turf_def 6
        name = "um_hotspring_yellowrock",
        anim = "um_hotspring_yellowrock",
        bank_build = "hfturf"
    })

-- Lava Caves Turf
AddTile(
    "UM_GRASSMAGMA", --tile_name 1
    "LAND",          --tile_range 2
    {                --tile_data 3
        ground_name = "magma_grass",
    },
    { --ground_tile_def 4
        name = "cleargrass",
        noise_texture = "levels/textures/ground_magma_grass.tex",
        runsound = "dontstarve/movement/walk_grass",
        walksound = "dontstarve/movement/walk_grass",
        snowsound = "dontstarve/movement/run_snow",
        mudsound = "dontstarve/movement/run_mud",
        colors = GROUND_OCEAN_COLOR
    },
    { --minimap_tile_def 5
        name = "hoodedmoss.tex",
        atlas = "ancienthoodedturf.xml",
        noise_texture = "mini_um_grassmagma.tex"
    },
    { --turf_def 6
        name = "magma_grass",
        anim = "magma_grass",
        bank_build = "hfturf"
    }
)

AddTile(
    "UM_MAGMA", --tile_name 1
    "LAND",     --tile_range 2
    {           --tile_data 3
        ground_name = "magma_rock",
    },
    {
        name = "rocky_clear",
        noise_texture = "ground_magma_rock.tex", --Gearless's art
        runsound = "dontstarve/movement/run_dirt",
        walksound = "dontstarve/movement/walk_dirt",
        snowsound = "dontstarve/movement/run_ice",
        mudsound = "dontstarve/movement/run_mud",
        colors = GROUND_OCEAN_COLOR
    },
    { --Placeholder minimap
        name = "hoodedmoss.tex",
        atlas = "ancienthoodedturf.xml",
        noise_texture = "mini_um_magma.tex"
    },
    { --Placeholder turf
        name = "um_magma",
        anim = "um_magma",
        bank_build = "hfturf"
    }
)


AddTile(
    "UM_MAGMA_LAVAMOLTEN", --tile_name 1
    "IMPASSABLE",          --tile_range 2 --can't be immpassible so we can do actions on it.
    {                      --tile_data 3
        ground_name = "floortox",
    },
    {
        name = "tile_invisible",
        noise_texture = "ground_invisible",
        runsound = "dontstarve/movement/run_dirt",
        walksound = "dontstarve/movement/walk_dirt",
        snowsound = "dontstarve/movement/run_ice",
        mudsound = "dontstarve/movement/run_mud",
        colors = GROUND_OCEAN_COLOR
    },
    { --minimap_tile_def 5
        name = "hoodedmoss.tex",
        atlas = "ancienthoodedturf.xml",
        noise_texture = "mini_um_magmamolten.tex"
    }
)

AddTile(
    "UM_MAGMA_LAVACOOLED", --tile_name 1
    "LAND",                --tile_range 2
    {                      --tile_data 3
        ground_name = "magma_rock",
    },
    {
        name = "rocky_clear",
        noise_texture = "ground_magma_cooled.tex", --Gearless's art
        runsound = "dontstarve/movement/run_dirt",
        walksound = "dontstarve/movement/walk_dirt",
        snowsound = "dontstarve/movement/run_ice",
        mudsound = "dontstarve/movement/run_mud",
        colors = GROUND_OCEAN_COLOR,
        cannotbedug = true,
        istemptile = true,
    },
    { 
        name = "hoodedmoss.tex",
        atlas = "ancienthoodedturf.xml",
        noise_texture = "mini_um_magma.tex"
    }
)


AddTile(
    "UM_FLOORTOX", --tile_name 1
    "IMPASSABLE",  --tile_range 2
    {              --tile_data 3
        ground_name = "floortox",
    },
    {
        name = "rocky",
        noise_texture = "ground_floortox.tex",
        runsound = "dontstarve/movement/run_marsh",
        walksound = "dontstarve/movement/walk_marsh",
        snowsound = "dontstarve/movement/run_ice",
        mudsound = "dontstarve/movement/run_mud",
        colors = GROUND_OCEAN_COLOR
    },
    { --minimap_tile_def 5
        name = "hoodedmoss.tex",
        atlas = "ancienthoodedturf.xml",
        noise_texture = "mini_ground_xenobasalt.tex"
    },
    { --turf_def 6
        name = "magma_rock",
        anim = "magma_rock",
        bank_build = "turf_archives"
    }
)

ChangeTileRenderOrder(WORLD_TILES.UM_MAGMA, WORLD_TILES.DIRT)
ChangeTileRenderOrder(WORLD_TILES.HOODEDFOREST, WORLD_TILES.DIRT)
ChangeTileRenderOrder(WORLD_TILES.ANCIENTHOODEDFOREST, WORLD_TILES.DIRT)
ChangeTileRenderOrder(WORLD_TILES.UM_HOTSPRING_YELLOWROCK, WORLD_TILES.DIRT)
ChangeTileRenderOrder(WORLD_TILES.UM_HOTSPRING_WHITEROCK, WORLD_TILES.DIRT)
ChangeTileRenderOrder(WORLD_TILES.UM_HOTSPRING_GRASS, WORLD_TILES.DIRT)
ChangeTileRenderOrder(WORLD_TILES.UM_FLOORTOX, WORLD_TILES.DIRT)
ChangeTileRenderOrder(WORLD_TILES.UM_HOTSPRING_GRASS, WORLD_TILES.DIRT)
ChangeTileRenderOrder(WORLD_TILES.UM_FLOODWATER_GROTTO, WORLD_TILES.PEBBLEBEACH, true)

ChangeMiniMapTileRenderOrder(WORLD_TILES.HOODEDFOREST, WORLD_TILES.DIRT)
ChangeMiniMapTileRenderOrder(WORLD_TILES.ANCIENTHOODEDFOREST, WORLD_TILES.DIRT)
ChangeMiniMapTileRenderOrder(WORLD_TILES.UM_HOTSPRING_YELLOWROCK, WORLD_TILES.DIRT)
ChangeMiniMapTileRenderOrder(WORLD_TILES.UM_HOTSPRING_WHITEROCK, WORLD_TILES.DIRT)
ChangeMiniMapTileRenderOrder(WORLD_TILES.UM_HOTSPRING_GRASS, WORLD_TILES.DIRT)

local function GetTileForHotspringFlooded(noise) -- Keep flooded hotspring area in the files for future replacement
    if noise < 0.2 then
        return WORLD_TILES.UM_HOTSPRING_GRASS
    elseif noise < 0.4 then
        return WORLD_TILES.UM_HOTSPRING_WHITEROCK
    elseif noise < 0.6 then
        return WORLD_TILES.UM_HOTSPRING_YELLOWROCK
    else
        return WORLD_TILES.UM_FLOODWATER_BROILING
    end
end

local function GetTileForHotspring(noise)
    if noise < 0.3 then
        return WORLD_TILES.UM_HOTSPRING_GRASS
    elseif noise < 0.5 then
        return WORLD_TILES.UM_HOTSPRING_WHITEROCK
    else
        return WORLD_TILES.UM_HOTSPRING_YELLOWROCK
    end
end

local function GetTileForHoodedForest(noise)
    if noise < 0.4 then
        return WORLD_TILES.HOODEDFOREST_FOLIAGE
    end
    return WORLD_TILES.HOODEDFOREST_FOLIAGE_DARK
end


-- AXE Tuning of the noise values
local function GetTileForHoodedForestSparse(noise)
    if noise < 0.5 then
        return WORLD_TILES.HOODEDFOREST_FOLIAGE
    end
    return WORLD_TILES.HOODEDFOREST_FOLIAGE_DARK
end

local function GetTileForRockyHoodedForest(noise)
    if noise < 0.8 then
        return WORLD_TILES.ROCKY
    end
    return WORLD_TILES.HOODEDFOREST_FOLIAGE_DARK
end

local function GetTileForSavannaHoodedForest(noise)
    if noise < 0.6 then
        return WORLD_TILES.SAVANNA
    end
    return WORLD_TILES.HOODEDFOREST_FOLIAGE_DARK
end

local function GetTileForMuddyHoodedForest(noise)
    if noise < 0.4 then
        return WORLD_TILES.MUD
    end
    return WORLD_TILES.HOODEDFOREST
end

local function GetTileForHotspringIA(noise)
    if noise < 0.3 then
        return WORLD_TILES.MAGMAFIELD
    elseif noise < 0.5 then
        return WORLD_TILES.UM_HOTSPRING_WHITEROCK
    end
    return WORLD_TILES.UM_HOTSPRING_YELLOWROCK
end

local function GetTileForHotspring_Foresty(noise)
    if noise < 0.3 then
        return WORLD_TILES.UM_HOTSPRING_WHITEROCK
    elseif noise < 0.5 then
        return WORLD_TILES.UM_HOTSPRING_GRASS
    end
    return WORLD_TILES.UM_HOTSPRING_YELLOWROCK
end

local function GetTileForLushMagma(noise)
    if noise < 0.5 then
        return WORLD_TILES.UM_GRASSMAGMA
    end

    return WORLD_TILES.UM_MAGMA
end

local function GetTileForVolcanoMagma(noise)
    if noise < 0.5 then
        return WORLD_TILES.UM_GRASSMAGMA
    elseif noise < 0.25 then
        return math.random() > 0.5 and WORLD_TILES.VOLCANO or WORLD_TILES.VOLCANO_ROCK
    end

    return WORLD_TILES.UM_MAGMA
end

local function GetTileForMagmaRole(noise)
    if noise < 0.5 then
        return WORLD_TILES.VENT
    end

    return WORLD_TILES.UM_MAGMA
end


local function GetTileForMagmaMix(noise)
    if noise < 0.5 then
        return WORLD_TILES.UM_GRASSMAGMA
    end

    return WORLD_TILES.UM_MAGMA
end

local function GetTileForGrottoPatchy(noise)
    if noise < 0.4 then
        return WORLD_TILES.UM_FLOODWATER_GROTTO
    elseif noise < 0.7 then
        return WORLD_TILES.PEBBLEBEACH
    end
    return WORLD_TILES.METEOR
end

local function GetTileForGrottoFloodLight(noise)
    if noise < 0.5 then
        return WORLD_TILES.UM_FLOODWATER_GROTTO
    elseif noise < 0.6 then
        return WORLD_TILES.PEBBLEBEACH
    end

    return WORLD_TILES.FUNGUSMOON
end

local function GetTileForGrottoFloodHeavy(noise)
    if noise < 0.65 then
        return WORLD_TILES.UM_FLOODWATER_GROTTO
    end

    return WORLD_TILES.FUNGUSMOON
end

local function GetTileForGrottoFloodHeavySandy(noise)
    if noise < 0.6 then
        return WORLD_TILES.UM_FLOODWATER_GROTTO
    elseif noise < 0.9 then
        return WORLD_TILES.PEBBLEBEACH
    end
    return WORLD_TILES.METEOR
end

local function GetTileForMoltenMagma(noise)
    if noise < 0.75 then
        return WORLD_TILES.UM_MAGMA_LAVATEMP
    end

    return WORLD_TILES.PEBBLEBEACH
end

local function GetTileForUnderGroundSwamp(noise)
    if noise < 0.4 then
        return WORLD_TILES.ROCKY
    elseif noise < 0.8 then
        return WORLD_TILES.MARSH
    end
    return WORLD_TILES.ROCKY
end

local function GetTileForUnderGroundLightFloodedSwamp(noise)
    if noise < 0.3 then
        return WORLD_TILES.UM_FLOODWATER_GROTTO
    elseif noise < 0.6 then
        return WORLD_TILES.MARSH
    end
    return WORLD_TILES.ROCKY
end

local function GetTileForUnderGroundFloodedSwamp(noise)
    if noise < 0.5 then
        return WORLD_TILES.UM_FLOODWATER_GROTTO
    elseif noise < 0.7 then
        return WORLD_TILES.MARSH
    end
    return WORLD_TILES.ROCKY
end


AddTile("UM_HOTSPRING", "NOISE")
AddTile("UM_HOTSPRING_IA", "NOISE")
AddTile("UM_HOTSPRING_FORESTY", "NOISE")
AddTile("UM_HOODED_FOREST", "NOISE")
AddTile("UM_HOODED_FOREST_SPARSE", "NOISE")
AddTile("UM_HOODED_ROCKY", "NOISE")
AddTile("UM_HOODED_FOREST_MUDDY", "NOISE")
AddTile("UM_HOODED_SAVANNA", "NOISE")

AddTile("UM_MAGMA_JUNGLY", "NOISE")
AddTile("UM_MAGMA_FUMAROLE", "NOISE")
AddTile("UM_MAGMA_MIX", "NOISE")
AddTile("UM_MAGMAVOLCANO_IA", "NOISE")

AddTile("UM_GROTTO_PATCHY", "NOISE")
AddTile("UM_GROTTO_LIGHTFLOODED", "NOISE")
AddTile("UM_GROTTO_HEAVYFLOODED", "NOISE")
AddTile("UM_GROTTO_HEAVYFLOODED_SANDY", "NOISE")
AddTile("UM_MAGMA_MOLTEN", "NOISE")
AddTile("UM_ROCKSWAMP", "NOISE")
AddTile("UM_ROCKSWAMP_LIGHTFLOODED", "NOISE")
AddTile("UM_ROCKSWAMP_FLOODED", "NOISE")

local NoiseTileFunctions = require("noisetilefunctions")

NoiseTileFunctions[WORLD_TILES.UM_HOTSPRING] = GetTileForHotspring
NoiseTileFunctions[WORLD_TILES.UM_HOTSPRING_IA] = GetTileForHotspringIA
NoiseTileFunctions[WORLD_TILES.UM_HOTSPRING_FORESTY] = GetTileForHotspring_Foresty

NoiseTileFunctions[WORLD_TILES.UM_HOODED_FOREST] = GetTileForHoodedForest

NoiseTileFunctions[WORLD_TILES.UM_HOODED_FOREST_SPARSE] = GetTileForHoodedForestSparse

NoiseTileFunctions[WORLD_TILES.UM_HOODED_ROCKY] = GetTileForRockyHoodedForest

-- AXE Additional noise tiles for expanded HF
NoiseTileFunctions[WORLD_TILES.UM_HOODED_FOREST_MUDDY] = GetTileForMuddyHoodedForest
NoiseTileFunctions[WORLD_TILES.UM_HOODED_SAVANNA] = GetTileForSavannaHoodedForest


NoiseTileFunctions[WORLD_TILES.UM_MAGMA_JUNGLY] = GetTileForLushMagma
NoiseTileFunctions[WORLD_TILES.UM_MAGMA_FUMAROLE] = GetTileForMagmaRole
NoiseTileFunctions[WORLD_TILES.UM_MAGMA_MIX] = GetTileForMagmaMix

NoiseTileFunctions[WORLD_TILES.UM_MAGMAVOLCANO_IA] = GetTileForVolcanoMagma

NoiseTileFunctions[WORLD_TILES.UM_MAGMA_MOLTEN] = GetTileForMoltenMagma

NoiseTileFunctions[WORLD_TILES.UM_ROCKSWAMP] = GetTileForUnderGroundSwamp
NoiseTileFunctions[WORLD_TILES.UM_ROCKSWAMP_LIGHTFLOODED] = GetTileForUnderGroundLightFloodedSwamp
NoiseTileFunctions[WORLD_TILES.UM_ROCKSWAMP_FLOODED] = GetTileForUnderGroundFloodedSwamp

NoiseTileFunctions[WORLD_TILES.UM_GROTTO_PATCHY] = GetTileForGrottoPatchy
NoiseTileFunctions[WORLD_TILES.UM_GROTTO_LIGHTFLOODED] = GetTileForGrottoFloodLight
NoiseTileFunctions[WORLD_TILES.UM_GROTTO_HEAVYFLOODED] = GetTileForGrottoFloodHeavy
NoiseTileFunctions[WORLD_TILES.UM_GROTTO_HEAVYFLOODED_SANDY] = GetTileForGrottoFloodHeavySandy

require("map/terrain")
--require("map/torreniv_terrain")

local filters = {
    -- AXE These evergreen ones are being overriden... maybe this shouldn't be.
    ["evergreen_sparse"] = { WORLD_TILES.ROAD, WORLD_TILES.WOODFLOOR, WORLD_TILES.SCALE, WORLD_TILES.CARPET, WORLD_TILES.CHECKER, WORLD_TILES.ROCKY, WORLD_TILES.DIRT, WORLD_TILES.DESERT_DIRT, WORLD_TILES.MONKEY_DOCK, WORLD_TILES.UM_HOTSPRING_WHITEROCK, WORLD_TILES.UM_HOTSPRING_YELLOWROCK, WORLD_TILES.HOODEDFOREST_FOLIAGE_DARK },
    ["evergreen_sparse_normal"] = { WORLD_TILES.ROAD, WORLD_TILES.WOODFLOOR, WORLD_TILES.SCALE, WORLD_TILES.CARPET, WORLD_TILES.CHECKER, WORLD_TILES.ROCKY, WORLD_TILES.DIRT, WORLD_TILES.DESERT_DIRT, WORLD_TILES.MONKEY_DOCK, WORLD_TILES.UM_HOTSPRING_WHITEROCK, WORLD_TILES.UM_HOTSPRING_YELLOWROCK, WORLD_TILES.HOODEDFOREST_FOLIAGE_DARK },
    ["evergreen_sparse_short"] = { WORLD_TILES.ROAD, WORLD_TILES.WOODFLOOR, WORLD_TILES.SCALE, WORLD_TILES.CARPET, WORLD_TILES.CHECKER, WORLD_TILES.ROCKY, WORLD_TILES.DIRT, WORLD_TILES.DESERT_DIRT, WORLD_TILES.MONKEY_DOCK, WORLD_TILES.UM_HOTSPRING_WHITEROCK, WORLD_TILES.UM_HOTSPRING_YELLOWROCK, WORLD_TILES.HOODEDFOREST_FOLIAGE_DARK },
    ["evergreen_sparse_tall"] = { WORLD_TILES.ROAD, WORLD_TILES.WOODFLOOR, WORLD_TILES.SCALE, WORLD_TILES.CARPET, WORLD_TILES.CHECKER, WORLD_TILES.ROCKY, WORLD_TILES.DIRT, WORLD_TILES.DESERT_DIRT, WORLD_TILES.MONKEY_DOCK, WORLD_TILES.UM_HOTSPRING_WHITEROCK, WORLD_TILES.UM_HOTSPRING_YELLOWROCK, WORLD_TILES.HOODEDFOREST_FOLIAGE_DARK },

    ["thicket_builder"] = { WORLD_TILES.HOODEDFOREST_FOLIAGE },
    ["hoodedtrapdoor"] = { WORLD_TILES.HOODEDFOREST_FOLIAGE_DARK },

    ["um_hotspring"] = { WORLD_TILES.UM_HOTSPRING_WHITEROCK, WORLD_TILES.UM_HOTSPRING_GRASS },
    ["magmarock"] = { WORLD_TILES.UM_HOTSPRING_WHITEROCK, WORLD_TILES.UM_HOTSPRING_GRASS, WORLD_TILES.UM_HOTSPRING_YELLOWROCK },
    ["magmarock1"] = { WORLD_TILES.UM_HOTSPRING_WHITEROCK, WORLD_TILES.UM_HOTSPRING_GRASS, WORLD_TILES.UM_HOTSPRING_YELLOWROCK },
    ["um_magmarock1"] = { WORLD_TILES.UM_GRASSMAGMA },

    ["magmarock_gold"] = { WORLD_TILES.UM_HOTSPRING_WHITEROCK, WORLD_TILES.UM_HOTSPRING_GRASS, WORLD_TILES.UM_HOTSPRING_YELLOWROCK },
    ["jungletree_burnt"] = { WORLD_TILES.UM_HOTSPRING_WHITEROCK, WORLD_TILES.UM_HOTSPRING_GRASS, WORLD_TILES.UM_HOTSPRING_YELLOWROCK },

    ["lava_pond_cave"] = { WORLD_TILES.UM_GRASSMAGMA },
    ["fyriterock"] = { WORLD_TILES.UM_GRASSMAGMA },
    ["um_pepperdragon_nest"] = { WORLD_TILES.UM_MAGMA },

    -- Moon Grotto Stuff
    ["molebat"] = { WORLD_TILES.FUNGUSMOON, WORLD_TILES.UM_FLOODWATER_GROTTO },
    ["molebathill"] = { WORLD_TILES.FUNGUSMOON, WORLD_TILES.UM_FLOODWATER_GROTTO },
    ["mushtree_moon"] = { WORLD_TILES.PEBBLEBEACH, WORLD_TILES.UM_FLOODWATER_GROTTO },
    ["lightflier_flower"] = { WORLD_TILES.UM_FLOODWATER_GROTTO },

    ["shockworm"] = { WORLD_TILES.PEBBLEBEACH, WORLD_TILES.FUNGUSMOON },
    ["zaspberry_plant"] = { WORLD_TILES.PEBBLEBEACH, WORLD_TILES.FUNGUSMOON },
    ["um_reeds_lunar"] = { WORLD_TILES.PEBBLEBEACH, WORLD_TILES.FUNGUSMOON },
    ["um_tentacle_moon"] = { WORLD_TILES.FUNGUSMOON },
    ["um_mushroom_moon"] = { WORLD_TILES.PEBBLEBEACH, WORLD_TILES.UM_FLOODWATER_GROTTO },
    ["um_largefern"] = { WORLD_TILES.MUD}, -- AXE disallow ferns spawning on mud tiles
     
    -- Cave Swamp Flooded Region
    ["riceplant"] = { WORLD_TILES.MARSH,WORLD_TILES.ROCKY},
    ["um_rockswamp_rock"] = { WORLD_TILES.UM_FLOODWATER_GROTTO},
    ["um_rockswamp_egg"] = { WORLD_TILES.UM_FLOODWATER_GROTTO},
    ["um_rockswamp_pillar"] = { WORLD_TILES.UM_FLOODWATER_GROTTO},

}

for k, v in pairs(filters) do
    GLOBAL.terrain.filter[k] = v
end

table.insert(GLOBAL.terrain.filter["rock1"], WORLD_TILES.HOODEDFOREST_FOLIAGE_DARK)
table.insert(GLOBAL.terrain.filter["rock1"], WORLD_TILES.HOODEDFOREST_FOLIAGE)
table.insert(GLOBAL.terrain.filter["rock2"], WORLD_TILES.HOODEDFOREST_FOLIAGE_DARK)
table.insert(GLOBAL.terrain.filter["rock2"], WORLD_TILES.HOODEDFOREST_FOLIAGE)

-- Cave Swamp Flooded Region
table.insert(GLOBAL.terrain.filter["tentacle"], WORLD_TILES.HOODEDFOREST_FOLIAGE_DARK)
table.insert(GLOBAL.terrain.filter["red_mushroom"], WORLD_TILES.HOODEDFOREST_FOLIAGE_DARK)
table.insert(GLOBAL.terrain.filter["green_mushroom"], WORLD_TILES.HOODEDFOREST_FOLIAGE)
table.insert(GLOBAL.terrain.filter["blue_mushroom"], WORLD_TILES.HOODEDFOREST_FOLIAGE_DARK)

GLOBAL.HOODED_GROUND_TYPES = {
    WORLD_TILES.HOODEDFOREST, WORLD_TILES.ANCIENTHOODEDFOREST, WORLD_TILES.HOODEDFOREST_FOLIAGE, -- 1,2,3
}
GLOBAL.PYRE_THICKET_GROUND_TYPES = {
    WORLD_TILES.UM_GRASSMAGMA, -- 1,2
}
GLOBAL.HOODED_ARENA_GROUND_TYPES = {
    WORLD_TILES.HOODEDFOREST, WORLD_TILES.ROCKY, -- 1,2
}
-- AXE Added another ground type set for the Himalaya setpiece
GLOBAL.FLOODED_GROTTO_GROUND_TYPES = {
    WORLD_TILES.UM_FLOODWATER_GROTTO,WORLD_TILES.METEOR,WORLD_TILES.PEBBLEBEACH -- 1,2
}
GLOBAL.ROCKSWAMP_GROUND_TYPES = {
        WORLD_TILES.UM_FLOODWATER_GROTTO,WORLD_TILES.MARSH,WORLD_TILES.ROCKY -- 1,2
}
-- Setup lava tiles
if not GLOBAL.WORLDGEN_MAIN and not GLOBAL.TileGroups.UMLavaTiles then
    GLOBAL.TileGroups.UMLavaTiles = GLOBAL.TileGroupManager:AddTileGroup()
    GLOBAL.TileGroups.ImpassableTilesNotUMLava = GLOBAL.TileGroupManager:AddTileGroup(GLOBAL.TileGroups.ImpassableTiles)

    GLOBAL.TileGroupManager:AddValidTile(GLOBAL.TileGroups.ImpassableTiles, GLOBAL.WORLD_TILES.UM_MAGMA_LAVAMOLTEN)
    GLOBAL.TileGroupManager:AddValidTile(GLOBAL.TileGroups.UMLavaTiles, GLOBAL.WORLD_TILES.UM_MAGMA_LAVAMOLTEN)
    GLOBAL.TileGroupManager:AddInvalidTile(GLOBAL.TileGroups.ImpassableTilesNotUMLava, GLOBAL.WORLD_TILES.UM_MAGMA_LAVAMOLTEN)
end

GLOBAL.UM_LAVA_TILES = {}
GLOBAL.UM_LAVA_TILES[GLOBAL.WORLD_TILES.UM_MAGMA_LAVAMOLTEN] = true

GLOBAL.UM_RegisterParticleWorldTileState(GLOBAL.WORLD_TILES.UM_MAGMA_LAVAMOLTEN, "levels/particle_tiles/lavamolten.tex", "shaders/tilelavamoltenstate.ksh", { has_variant = true, layer = GLOBAL.LAYER_GROUND, sort = -1 })
GLOBAL.UM_RegisterParticleWorldTileState(GLOBAL.WORLD_TILES.UM_FLOODWATER_GROTTO, "levels/particle_tiles/um_floodwater_grotto.tex", "shaders/tilefloodwaterstate.ksh", { has_variant = true, layer = GLOBAL.LAYER_GROUND, sort = 1 })


--

local GroundTiles = require("worldtiledefs")

local ground_table = GroundTiles.ground

-- Make sure lava tiles always sort below all land tiles
local _Initialize = GroundTiles.Initialize
local function Initialize(...)
    --Ground
    local ground_land_first
    for i, ground in ipairs(ground_table) do
        if ground[1] ~= nil and GLOBAL.IsLandTile(ground[1]) then
            ground_land_first = ground[1]
            break
        end
    end

    local um_lava_tile_order = {}
    for i, v in ipairs(ground_table) do
        if GLOBAL.UM_LAVA_TILES[v[1]] then
            table.insert(um_lava_tile_order, { v[1], i })
        end
    end
    table.sort(um_lava_tile_order, function(a, b) return a[2] < b[2] end)
    for i, data in ipairs(um_lava_tile_order) do
        local tile = data[1]
        if tile ~= ground_land_first then
            ChangeTileRenderOrder(tile, ground_land_first, false)
        end
    end
    return _Initialize(...)
end

GroundTiles.Initialize = Initialize

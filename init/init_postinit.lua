local package = GLOBAL.package

-- Update this list when adding files
local component_post = {
    "healer",
    "groundpounder",
    "propagator",
    "moisture",
    "equippable",
    "weapon",
    --"hunter",
    "kramped",
    "explosiveresist",
    --"workable",
    "sleepingbaguser",
    "hounded",
    "sleeper",
    "fueled",
    "freezable",
    --"perishable",
    --"carnivalevent",
    "lootdropper",
    "ambientsound",
    "foodaffinity",
    "eater",
    "edible",
    "inventory", -- This is an attempt at manually fixing an issue when people are checked for insulation. -scrimbles
    "messagebottlemanager",
    "fishingnet",
    "boatleak", -- for custom boat patches.
    "wisecracker",
    "boatphysics",
    "playerspawner",
    --"drownable",
    "combat",
    "combat_replica",
    "hullhealth",
    "health",
    --"spellbook"
    "finiteuses",
    "piratespawner",
    "repairable",
    "sewing",
    "container",
    "weather",
    "worldtemperature",
    "worldwind",
    "planardamage",
    "planarentity",
    "firedetector",
    "unwrappable",
    "playeractionpicker", -- this exists to allow wingsuit to be used on ocean tiles and stuff
    "slipperyfeet",       --pls keep it its really funny.
    "walkableplatformplayer",
    "schoolspawner",
    "builder",
    "spellcaster",
    "raindome",
    "fillable",
    "canopyshadows",
    --"raindome"
    "stewer",
    "boatmagnet",
    "moosespawner",
    "wateryprotection",
    "placer",     --handles hiding the placer for the boat bottle when no boat is present in the bottle
    "mast",       --handles not spawning the mast sink fx when despawning a boat with the boat bottle
    "moonstorms", -- Handles lunar bee respawns,
    "locomotor",
    "beargerspawner",
    "floater",
    "temperature",
    "playercontroller",
    "possessedaxe",
    "inventoryitem",
    "retrofitcavemap_anr",
    "fumarolelocaltemperature",
    "pickable",
    "actionqueuer",
    "wavemanager",
    "seamlessplayerswapper",
    "grottowarmanager",
    "quaker",
    --"oldager",
    "sheltered",
    "sanityaura" -- AXE The purpose of this postinit is to make the garlic braid HF trinket modify sanity auras.
}

local prefab_post = {
    "butterfly",
    "ressurectionstone",
    "sewing_mannequin",
    "atrium_gate",
    "dragonfly",
    "wardrobe",
    "shieldofcthulu",
    "clockworks",
    "flingobalance",
    --"chester",
    "mushlight",
    --"toadstool_cap", Moved to init_uncompromising_mod.lua
    "amulet",
    "cave_entrance_open",
    "catcoon",
    "forest",
    "cave",
    "world",
    "antlion",
    "minifan",
    "spider",
    "hound",
    "ash",
    "bunnyman",
    "walls",
    "infestables",
    "foodbuffs",
    "hermitcrabtea_buffs",
    "mutatedhound",
    "skeleton",
    "berrybush",
    --"papyrus",
    "sporecloud",
    "featherhat",
    --"malbatross",
    "mushrooms",
    "rock_ice",
    --"oasislake",
    --"shadowcreature",
    --"lureplant",
    --"spiderden",
    "stafflights",
    "armor_ruins",
    "sweatervest",
    "fans",
    "rocks",
    --"rock_avocado_fruit_sprout_sapling",
    "heatrock",
    --"dragonfly_spawner",
    "rneghostfire",
    "monkey",
    "batcave",
    "rain",
    "molehat",
    "armor_bramble",
    --"woby",
    "cave_network",
    "critterlab",
    "wobster",
    "trinkets", -- This is for the grave mound cc trinkets
    "trap",     -- prevents traps and rabbits from 'sleeping' off screen
    "moonbase",
    "koalas",
    "pumpkin_lantern",
    "piggyback",
    "nightlight",
    "tophat",
    "ruinsstatues",
    "moondial",
    --"deciduoustrees",
    "pktrades",
    "pigking",
    "marblebean",
    --"reviver",
    --"bundle",
    "eyebrella",
    "birds",
    "tonichandlers",
    "houndwarning",
    --"carnival_host",
    "spider_whistle",
    "spider_healer",
    "siestahut",
    "bedroll_furry",
    "bees",
    "beemine",
    "farmplants",
    "rainhat",
    "darts",
    "terrarium",
    "bandage",
    "grassgekko",
    "minotaur_drops",
    "frog",
    "klaus_sack",
    "klaus",
    "krampus",
    "krampus_sack",
    "waterplant",
    --"grassgator",
    "alterguardian",
    "seasonal_shoals",
    "lantern",
    "minerhat",
    "shark",
    "fertilizer",
    "stinger",
    "boat_pirate",
    "trident", -- for giving the leak a cause.
    "boat_bumpers",
    "weapons",
    "bigshadowtentacle",
    "mast",
    "multitool_axe_pickaxe",
    "staffs", -- generic staffs.
    "stalker",
    "sacred_chest",
    "vetcurse_drops",
    "mermhat",
    "wptags",
    "inventoryitem_classified",
    --"renameable_items",
    "lightninggoatherd",
    "firenettles",
    "staff_tornado",
    "rainometer",
    "winterometer",
    "mooneye",
    "bomb_lunarplant",
    "compostingbin",
    "plantables",
    "compass",
    "archive_lockbox",
    "seedpouch",
    --"wormhole",
    "voidcloth_umbrella",
    "daywalker",
    "mushroom_farm",
    "mushtrees",
    "toolbox_items",
    "scrap_monoclehat",
    "otter",
    "stash_map",
    "monkeyhut",
    "lava_pond",
    "junk_pile_big",
    "seastack", -- loot changes
    "ruins_bat",
    "mushgnome_spawner",
    "spiderqueen",
    "snowman",
    "lighter",
    "molebat",
    "lightning_rod",
    "antlionhat",
    "ice_shield_piercing",
    "bullkelp_root",
    --"balatro_machine", -- Keeping this here for Later.
    "walrus_camp",
    "firestaff",
    "worms",
    --"rabbitking",
    "cave_vents",
    "cave_vent_mite",
    "bananabush",
    "tillweedsalve",
    "um_moonmutables",
    "rocky",
    "slurper",
    "kelphat",
    "strawhat",
    "monkey_smallhat",
    "cane",
    "onemanband",
    "cursed_monkey_token",
    "slurtle_shellpieces",
    "fused_shadeling",
    "eyeturret",

    -- AXE The purposes of these postinits are as follows
    "wateringcan", -- Make watering items not change temperature
    "honey_trail", -- Add washable tags to both Vanilla and Cherry Forest Honey Trails - allows washing away
    "spider_healer_item" -- Add to the existing capabilities, make it apply a health buff to all spider-kind it influences
}

local stategraph_post = {
    "wilson",
    "wilson_client",
    "spider",
    "frog",
    --"wobysmall",
    --"shadowcreature",
    "stalker_minion",
    --"merm",
    "carnival_host",
    "catcoon",
    "powdermonkey",
    "brightmare_gestalt",
    "moose",
    "mossling",
    "hound",
    "bigshadowtentacle",
    "worm",
    "slurtle",
    "monkey"
}

local class_post = {
    "components/inventoryitem_replica",
    --"screens/playerhud",
    --"widgets/itemtile",
    --"widgets/hoverer",
    "widgets/moisturemeter",
    "widgets/controls",
    "widgets/craftslot",
    "widgets/bloodover",
    "widgets/inventorybar",
    "widgets/containerwidget",
    "widgets/statusdisplays",
    "screens/scrapbookscreen",
    "widgets/healthbadge"
}

local brain_post = {
    --"hound",
    "frog",
    "krampus",
    "shouldpanic",
    "chester",
    "mossling",
    "perd",
    --"catcoon",
    "walrus",
    "deer",
    "hound",
    "brightmare_gestalt",
    "beefalo",
    "dragonfly"
}

--package post system courtesy of IA team!
local package_post = {
    ["components/map"] = "map",
    ["shadeeffects"] = "shadeeffects",
}

local _require = GLOBAL.require
function GLOBAL.require(modulename, ...)
    local post_modulename = package_post[modulename] or nil
    local should_load = post_modulename and package.loaded[modulename] == nil and GLOBAL.kleifileexists("scripts/" .. modulename .. ".lua") and GLOBAL.kleifileexists(MODROOT .. "postinit/package/" .. post_modulename .. ".lua")
    local rets = { _require(modulename, ...) }
    if should_load then
        --print("loading module post", "scripts/" .. modulename, MODROOT .. "postinit/package/" .. post_modulename)
        modimport("postinit/package/" .. post_modulename)
    end
    return GLOBAL.unpack(rets)
end

if UM_CONFIG.WIXIE_WALTER then
    local wixie_prefabs = {
        "extra_claustrophobia_checks", -- extra tag that wixie checks when registering claustrophobia, for stuff like jackolanterns and ruins relics
        "slingshot",                   -- stuff for new slingshot aiming and wixie exclusivity
        "slingshotammo",               -- no skill
        "walter",                      -- all of walters things, including woby action
        "wobysmall",
        "wobybig",
        "wormhole",      -- wixie loses more sanity from wormholes
        "sculptingtable" -- Sculpting table crashes if picker inventory is nil
    }
    local wixie_components = {
        "healer",          -- Walter gets a 50% bonus from healing items, over time. works on companions too.
        "bufferedaction",  -- This handles wixie sending an rpc with the mouse pointer click location
        "wobypicking",     -- This reroutes the pickup action and pickable component to add items to wobys container instead of a nil inventory
        "dryer",           -- This reroutes the dryer harvest action to add items to a container instead of a nil inventory
        "channelcastable", -- Just a dirty wrap of the component to stop it from removing the channelcastable component from her weapon when unequipped
    }

    for k, v in ipairs(wixie_prefabs) do
        modimport("wixie_postinit/prefabs/" .. v)
    end

    for k, v in ipairs(wixie_components) do
        modimport("wixie_postinit/components/" .. v)
    end

    modimport("wixie_postinit/walter_actions")
    modimport("wixie_postinit/widgets/controls") -- Claustrophobia overlay init

    modimport("wixie_postinit/stategraphs/SGwixie")
    modimport("wixie_postinit/stategraphs/SGwixie_client")
    modimport("wixie_postinit/stategraphs/SGwobysmall")

    modimport("wixie_postinit/walter_strings")
    modimport("wixie_postinit/wixie_strings")
    modimport("wixie_postinit/wixie_shipwrecked")

    RemapSoundEvent("dontstarve/characters/wixie/death_voice", "wixie/characters/wixie/death_voice")
    RemapSoundEvent("dontstarve/characters/wixie/hurt", "wixie/characters/wixie/hurt")
    RemapSoundEvent("dontstarve/characters/wixie/talk_LP", "wixie/characters/wixie/talk_LP")
    RemapSoundEvent("dontstarve/characters/wixie/ghost_LP", "wixie/characters/wixie/ghost_LP")
    RemapSoundEvent("dontstarve/characters/wixie/nightmare_LP", "wixie/characters/wixie/nightmare_LP")
    RemapSoundEvent("dontstarve/characters/wixie/yawn", "wixie/characters/wixie/yawn")
    RemapSoundEvent("dontstarve/characters/wixie/emote", "wixie/characters/wixie/emote")
    RemapSoundEvent("dontstarve/characters/wixie/pose", "wixie/characters/wixie/pose")
    RemapSoundEvent("dontstarve/characters/wixie/yawn", "wixie/characters/wixie/yawn")
    RemapSoundEvent("dontstarve/characters/wixie/eye_rub_vo", "wixie/characters/wixie/eye_rub_vo")
    RemapSoundEvent("dontstarve/characters/wixie/carol", "wixie/characters/wixie/carol")
    RemapSoundEvent("dontstarve/characters/wixie/sinking", "wixie/characters/wixie/sinking")
end

if GetModConfigData("hangyperds") then
    table.insert(stategraph_post, "perd")
    table.insert(brain_post, "perdhungry")
    table.insert(prefab_post, "perd")
end

if GetModConfigData("harder_deerclops") then
    table.insert(stategraph_post, "deerclops")
    table.insert(prefab_post, "deerclops")
end

if GetModConfigData("harder_moose") then
    table.insert(prefab_post, "moose")
    table.insert(brain_post, "moose")
end

if GetModConfigData("harder_bearger") then
    table.insert(stategraph_post, "bearger")
    table.insert(prefab_post, "bearger")
    --table.insert(brain_post, "bearger")
end

if GetModConfigData("harder_leifs") then
    table.insert(stategraph_post, "Leif")
    table.insert(prefab_post, "leif")
    table.insert(brain_post, "leif")
end

if GetModConfigData("rework_minotaur") then
    table.insert(stategraph_post, "minotaur")
    table.insert(prefab_post, "minotaur")
end

if GetModConfigData("harder_lavae") then
    table.insert(prefab_post, "lavae")
end

if GetModConfigData("pinelings") then
    table.insert(prefab_post, "evergreen_stump")
end

if GetModConfigData("angrypenguins") then
    table.insert(prefab_post, "penguin")
    table.insert(prefab_post, "penguin_ice") -- I think that should go too?  idk right here
end

if GetModConfigData("harder_pigs") then
    table.insert(prefab_post, "pigman")
    table.insert(brain_post, "pig")
    table.insert(stategraph_post, "pigbunny")
end

if GetModConfigData("angry_werepigs") then
    table.insert(brain_post, "werepig")
end

if GetModConfigData("walrus") then
    table.insert(prefab_post, "walrus")
    table.insert(stategraph_post, "walrus")
end
if GetModConfigData("harder_beefalo") then
    table.insert(stategraph_post, "Beefalo")
end

if GetModConfigData("firehound") then
    table.insert(prefab_post, "firehound")
end

if GetModConfigData("icehound") then
    table.insert(prefab_post, "icehound")
end

if UM_CONFIG.HARDER_SPIDER_QUEEN then
    --table.insert(prefab_post, "spiderqueen")
    table.insert(stategraph_post, "spiderqueen")
end

if GetModConfigData("pocket_powertrip_") then
    table.insert(prefab_post, "pocket_powertrip")
end

if GetModConfigData("inventory_backpacks") then
    table.insert(prefab_post, "inventory_backpacks")
end

if GetModConfigData("harder_koalefants") then
    table.insert(stategraph_post, "koalefant")
end

if GetModConfigData("reworked_eyes") then
    table.insert(prefab_post, "eyeofterror")
    table.insert(stategraph_post, "eyeofterror")
end

if GetModConfigData("scalemailbuff") then
    table.insert(prefab_post, "armor_dragonfly")
end

if (not GLOBAL:IsIslandOrVolcanoWorld() or GetModConfigData("um_music", true)) then
    table.insert(component_post, "dynamicmusic")
end

if GetModConfigData("winter_burning") and not TUNING.DSTU.ISLAND_ADVENTURES then
    table.insert(component_post, "burnable")
end

if GetModConfigData("amalgams") then
    table.insert(prefab_post, "chessjunk")
end
--[[
if GetModConfigData("moon_transformations") then
    table.insert(prefab_post, "flower")
end
]]
if GetModConfigData("electricalmishap_") ~= 0 then
    table.insert(prefab_post, "nightstick")
end

if GetModConfigData("fiendforcedmetodothis") then
    table.insert(prefab_post, "snurtle")
end

if GetModConfigData("harder_krampus") then
    table.insert(stategraph_post, "krampus")
end


if GetModConfigData("beefalo_nerf") then
    table.insert(component_post, "rider")
end

if GetModConfigData("harder_beequeen") then
    table.insert(prefab_post, "beequeen")
    table.insert(prefab_post, "beeguard")

    table.insert(stategraph_post, "beequeen")
    table.insert(stategraph_post, "beeguard")

    table.insert(brain_post, "beequeen")
end

-- if GetModConfigData("boatturning") then
--    table.insert(prefab_post, "boat")
-- end

if GetModConfigData("changed_shadow_pieces") then
    --table.insert(prefab_post, "shadow_knight")
    table.insert(stategraph_post, "shadow_bishop")
    --table.insert(stategraph_post, "shadow_knight")
    table.insert(prefab_post, "shadowchesspieces") --changes to  all 3 pieces. (no collision and shadowcrown loot)
end

if GetModConfigData("hambatnerf") then
    table.insert(prefab_post, "hambat")
end

if GetModConfigData("mermtweaks") then
    table.insert(prefab_post, "mermhouse")
end

if GetModConfigData("townportal_rework") then
    table.insert(prefab_post, "townportal")
end

if GetModConfigData("monstersmallmeat") then
    table.insert(prefab_post, "bat")
    table.insert(prefab_post, "cookiecutter")
end

if GetModConfigData("cookiecutterhat") then
    table.insert(prefab_post, "cookiecutterhat")
end

--[[if GetModConfigData("boss_resistance_") then
    modimport("postinit/boss_resistance")
end]]

if GetModConfigData("heatwaves") then
    table.insert(component_post, "wildfires")
end

if GetModConfigData("smog") then
    table.insert(prefab_post, "dragoonegg")
    table.insert(component_post, "geyserfx")
end

if GetModConfigData("infinite_blueprints_") then
    table.insert(component_post, "teacher")
end

if GetModConfigData("celestialitems_revert") then
    table.insert(prefab_post, "glasscutter")
end

if GetModConfigData("funcap_fun") then
    table.insert(prefab_post, "mushroom_hats")
end

modimport("postinit/sim")
modimport("postinit/any")
modimport("postinit/player")

for _, v in pairs(component_post) do
    modimport("postinit/components/" .. v)
end

for _, v in pairs(prefab_post) do
    modimport("postinit/prefabs/" .. v)
end

for _, v in pairs(stategraph_post) do
    modimport("postinit/stategraphs/SG" .. v)
end

for _, v in pairs(brain_post) do
    modimport("postinit/brains/" .. v .. "brain")
end

for _, v in pairs(class_post) do
    -- These contain a path already, e.g. v= "widgets/inventorybar"
    modimport("postinit/" .. v)
end

if UM_CONFIG.ARMORREWORK then
    modimport("postinit/armor_rework")
end

modimport("scripts/um_corpse_defs")
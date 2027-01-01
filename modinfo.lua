--live: 󰀕 white skull
--beta: 󰀕 red skull
name = "󰀕 Uncompromising Mode"
-- borrowed from IA
folder_name = folder_name or "workshop-"
if not folder_name:find("workshop-") then
    name = "[LOCAL] - " .. name
end

--MAJOR.MINOR.FIX
--INCREASE THIS VERSION
local _version = "6.2.2"

description = [[
    󰀔 ["On The Rocks!" v1.10  (Beta ver: v]] .. _version .. [[)]
Uncompromising Mode is like a potluck.

Latest update features:
- New Biomes
- New Old Biomes
- New Faces
- New Old Faces
- Lots of bloat...
- Lots of promises...
- Yes Winky.
- Moss.

󰀏 NEXT UPDATE: Under the Weather, Part 2 "Singing in the Rain". But maybe not. ]]

author = "󰀈 The Uncomp Dev Team 󰀈"

version = "On The Rocks! v1.6 Testing v" .. _version


--forumthread = "/topic/111892-announcement-uncompromising-mode/"

api_version = 10

dst_compatible = true
dont_starve_compatible = false
reign_of_giants_compatible = false
hamlet_compatible = false

forge_compatible = false

all_clients_require_mod = true

icon_atlas = "modicon.xml"
icon = "modicon.tex"

server_filter_tags = { "uncomp", "UM", "uncompromising", "DSTU", "collab", "overhaul", "hard", "difficult", "madness", "challenge",
    "hardcore", "um_beta" } --REMOVE THE UM_BETA TAG LATER

priority = -10

------------------------------
-- local functions to makes things prettier

local section_counter = 0
---@param title string
---@param is_section_start? boolean
local function Header(title, is_section_start)
    section_counter = section_counter + 1
    local data = {
        name = "section_" .. section_counter,
        label = title,
        hover = "",
        options = { { description = "", data = false } },
        default = false,
    }

    if is_section_start ~= false then --explicit false check because we assume nil = true in this case.
        data.section_start = true -- for configs extended support.
    end

    return data
end

local function SkipSpace()
    return {
        name = "",
        label = "",
        hover = "",
        options = { { description = "", data = false } },
        default = false
    }
end

---@param name string
---@param label string
---@param hover string
---@param default boolean
---@param client? boolean
local function BinaryConfig(name, label, hover, default, client)
    return {
        name = name,
        label = label,
        hover = hover,
        options = { { description = "Enabled", data = true, hover = "Enabled." },
            { description = "Disabled", data = false, hover = "Disabled." } },
        default = default,
        client = client
    }
end
------------------------------

configuration_options = {
    ------------------------------
    -- Beta Compatibility --
    ------------------------------
    --    Header("DST Beta Compatibility"),
    ------------------------------
    --    BinaryConfig("beta_compatibility", "March QoL Beta", "This will enable proper compatibility for the beta Crafting, Ancient Guardian, and Varg Waves features.", false),|
    --    SkipSpace(),

    ------------------------------
    -- Core Gameplay --
    ------------------------------

    Header("Client-Side"),
    {
        name = "",
        label = "How to access client section",
        hover = "Access client options here:\nMain Menu → Mods → Server Mods → " .. name,
        options =
        {
            { description = "󰀏", data = "", hover = "" },
        },
        default = "",
    },
    BinaryConfig("um_music", "Official Soundtrack", "Disable this if you are crashing when using client music mods or some other incompatibility.", true, true),
    BinaryConfig("ui_showmultiproducts", "Show Craft Amounts", "Shows how many products a crafting recipe will yield, if it's more than one.\n(from the client mod \"Show Multiple Products\" by ClumsyPenny)", true, true),
    {
        name = "ui_showmultiproducts_font",
        label = "Show Craft Amounts Font",
        hover = "Changes the font for the numbers.\n(from the client mod \"Show Multiple Products\" by ClumsyPenny)",
        options =
        {
            { description = "NUMBERFONT",       data = "NUMBERFONT",  hover = "More rounded letters." },
            { description = "TALKINGFONT",      data = "TALKINGFONT", hover = "Similar to the original mod, but with thicker outlines." },
            { description = "Classic (UIFONT)", data = "UIFONT",      hover = "The same as the original mod." }
        },
        default = "NUMBERFONT",
        client = true
    },
    BinaryConfig("ui_showvetcurse", "Show Curse Icon", "Show the bottom right Veteran's Curse icon, which provides helpful information on the curse.", true, true),
    BinaryConfig("um_tips_only", "UM Loading Tips Only", "Disables vanilla Loading Tips, so only Uncompromising Mode's Loading Tips will appear in the loading screen while joining a world!", false, true),
    BinaryConfig("um_storms_over", "Tornadoes - Reduced VFX", "Reduces the overall intensity of the visual effects on both the overlay and rain near tornadoes.", false, true),
    {
        name = "wathom_nightvision",
        label = "Wathom - Alt Night Vision Filter",
        hover = "Enable this for a alternate Night Vision filter if you experience eye strain.",
        options =
        {
            { description = "Red",             data = "red",  hover = "Red filter, like moggles." },
            { description = "Black and White", data = "bnw",  hover = "Black and White, like the original night vision." },
            { description = "Default",         data = "blue", hover = "Default, blue filter." }
        },
        default = "blue",
        client = true
    },
    BinaryConfig("ui_healthpenalty_grey", "Grey Health Penalty", "Color/Colour Health Penalty as grey when below 25%.", true, true),

    SkipSpace(),

    Header("Mod Compatibility"),
    BinaryConfig("worldgenmastertoggle", "Worldgen Master Toggle", "Toggles ALL worldgen.", true),
    SkipSpace(),

    Header("In Development"),
    --BinaryConfig("ck_loot", "Additional Crab King Loot",
        --"Crab King now drops unique loot based on the gems used.\nMissing art assets.", false),
    BinaryConfig("nightterrors", "Night Terrors", "New Moons are accompanied by a maddening nightmare fog.\nEvents occur based on player sanity.", false),
    BinaryConfig("food_stats", "Dynamic Food Stats", "Makes crockpot dishes take into account the ingredients it was made with.\nMakes crockpot dishes unstacklable.", false),
    BinaryConfig("armorrework", "Armor Rework",
        "Armor provides significantly less protection, with higher absorption armor being weakened more than lower absorption armor.",
        true),
    SkipSpace(),

    ------------------------------
    -- Core Gameplay Reworks --
    ------------------------------
    Header("Core Gameplay"),
    BinaryConfig("gemology", "Gemology", "Gemology adds an equipment enchantment system using Strange Gems, found throughout the caves.", true),
    --BinaryConfig("caved", "[IMPORTANT] Cave Config",
    --"Switches some things around so players who can't run Caves can still enjoy the game. ENABLE IF CAVES ARE ENABLED!",
    --true),
    BinaryConfig("no_winter_growing_", "No Winter Growing",
        "Makes a few food sources such as Kelp and Stone Fruit not grow in Winter.", true),
    BinaryConfig("beefalo_nerf", "Beefalo Nerf", "Players will take half of the damage that the Beefalo takes.", true),
    {
        name = "fireloot_",
        label = "Burning Loot Drop Rework",
        hover = "Loot no longer gets destroyed when a mob is burnt to death. Mobs will explode on death, dealing damage and lighting things on fire, based on loot dropped.",
        options = {
            { description = "Explosion On", data = 3 },
            { description = "Explosion Off", data = 2 },
            { description = "Off", data = false } },
        default = 3
    },
    BinaryConfig("longpig", "Long Pig", "Telltale Hearts now require 'Long Pig' from skeletons to hinder amassing large numbers of them.", false),

    BinaryConfig("maxhpdeath", "Max Health Death", "Dying in any way will leave you with reduced Max HP, stacking with the penalties from some revival methods.", true),
    BinaryConfig("maxhphitters", "Max Health Mob",
        "Some monsters deal Max HP damage.\nTurn this off if you're having problems with mods which also interact Max HP.",
        true),
    BinaryConfig("maxhungerdamage", "Max Health Starving", "Starving will deal max health damage after a brief delay.", true),
    BinaryConfig("maxtempdamage", "Max Health Temperature", "Freezing and Overheating will deal max health damage after a brief delay.", true),
    -- {
    -- name = "rne chance",
    -- label = "Random Night Event Chance",
    -- hover =
    -- "Random Night Events have a default 40% chance to occur each night. They are disabled before Day 5.",
    -- options = {
    -- { description = "None", data = 100 }, { description = "10%", data = 0.9 },
    -- { description = "20%",  data = 0.8 },
    -- { description = "30%",  data = 0.7 }, { description = "40%", data = 0.6 },
    -- { description = "50%", data = 0.5 },
    -- { description = "60%", data = 0.4 }, { description = "70%", data = 0.3 },
    -- { description = "80%", data = 0.2 },
    -- { description = "90%", data = 0.1 }, { description = "INSANITY", data = 0 } },
    -- default = 0.8
    -- },
    --BinaryConfig("compromising_vortex", "Non-lethal Shadow Vortex",
    --    "Shadow Vortex now teleports you to some random place.", false),
    BinaryConfig("foodregen", "Over Time Food Stats", "Health and Sanity from foods is applied over time, each food acting as a seperate stackable health or sanity regen buff.", true),
    BinaryConfig("rat_raids", "Rat Raids", "Rats will gain or lose points toward raiding your base depending on spoiled food in it and Wild Burrows in your world, similar to Naughtiness.", true),
    {
        name = "vetcurse_",
        label = "Veteran's Curse",
        hover = "Veteran's curse is an optional difficulty mode, which increases risk & reward.",
        options = {
            { description = "Default", data = "default" },
            { description = "Always On", data = "always" },
            { description = "Off", data = false } },
        default = "default"
    },
    BinaryConfig("limbo_leap", "Limbo Leap", "Allows dead players to teleport to the spawn portal.", true),
    SkipSpace(),

    Header("Shadow Creatures"),
    BinaryConfig("harder_shadows", "Harder Nightmare Creatures", "Insanity is a bigger threat now. Those who pass the brink may never return.", true),
    BinaryConfig("dreadeyes_allowed", "Dread Eye", "Looming threat which disguises as structures nearby, be careful getting close and keep on the move.", true),
    BinaryConfig("creepingfear_allowed", "Creeping Fear", "Once your insanity has reached its end, all the fear you've experienced will come rushing back to you.", true),
    SkipSpace(),

    ------------------------------
    -- Character Reworks --
    ------------------------------
    Header("Characters"),
    ------------------------------
    BinaryConfig("wixie_walter", "Wixie & Walter Rework", "Enable Uncompromising Mode's Wixie, the Delinquent, who expands on Walter's slingshot, while Walter gets new interactions and mechanics with Woby!", true),
    BinaryConfig("woby_hunger_classic", "Classic Woby Hunger Meter", "Enables the classic Uncompromising Mode version of Woby's hunger meter.", true),
    --BinaryConfig("wixie_birds", "Wixie: Slingshot Nerfs", "Slingshots can't hit birds & rabbits.", true),
    BinaryConfig("funny rat", "Winky", "Enable Uncompromising Mode's Winky, the Vile Vermin.", true),
    BinaryConfig("holy fucking shit it's wathom", "Wathom", "Enable Uncompromising Mode's Wathom, the Forgotten Parody.", true),
    {
        name = "wathom_ampvulnerability",
        label = "Wathom - Amped Vulnerability",
        hover = "Wathom takes more damage when amped.",
        options = {
            { description = "5x (Default)", data = 5 },
            { description = "4x", data = 4 },
            { description = "3x", data = 3 },
            { description = "2x", data = 2 } },
        default = 5
    },
    {
        name = "wathom_armordamage",
        label = "Wathom - Armor Damage",
        hover = "Wathom can take increased damage, choose if armor damage is ignored.",
        options = {
            {
                description = "Include Armor",
                data = true,
                hover = "Wathom multiplies incoming damage by the current damage multiplier"
            },
            {
                description = "Don't include armor",
                data = false,
                hover = "Wathom multiplies resulting damage by the current damage multiplier."
            } },
        default = true
    },
    BinaryConfig("wathom_max_dmg", "Wathom - Damage Cap",
        "Wathom's damage is capped at 600 to limit his absurd burst damage potential.", false),
    BinaryConfig("wathom_undeath", "Wathom - Undeath", "Enables Wathom undeath mechanic when he dies while his adrenaline is high.",
        true),
    BinaryConfig("bernie_buffs", "Willow - Bernie Buffs",
        "Holding Bernie prevents shadows from aggroing.", true),
    BinaryConfig("wendy", "Wendy", "Petals inside Sisturn decay into Mourning Glory.", true),
    BinaryConfig("wx78", "WX-78", "No longer heals from lightning.", true),
    BinaryConfig("wx78_backupbody", "WX-78 - Backup Chassis", "Stats are no longer saved per Backup Chassis, except Shield.", true),
    --BinaryConfig("wxless", "WX-78 - Rework",
    --    "Changes the way WX's charge and circuit systems works, alongside the effects of circuits", true),
    --BinaryConfig("wxlessspeedbump", "WX Speed circuit collision",
    --    "Enable to make reworked WX not bump into mobs with speed circuits", false),
    --{
    --name = "wicker_inv_regen",
    --label = "Wicker's Regeneration",
    --hover = "Configure how Wickerbottom's books regen.",
    --options = {
    --{
    --description = "Inventory",
    --data = "inv",
    --hover = "Additionally, bookcase now takes 4 Boards, instead of 2 Living Logs."
    --},
    --{
    --description = "No Regen",
    --data = "noregen",
    --hover = "Completely disables book regen."
    --},
    --{
    --description = "Bookcase",
    --data = "vanilla",
    --hover = "Like vanilla."
    --}
    --},
    --default = "vanilla",
    --},
    {
        name = "wickerbottom_changes",
        label = "Wickerbottom",
        hover = "Wickerbottom teaches the basics to those around her. Practical Rain Rituals can drive Tornadoes away. Lunar Grimoire only mutates those around it.",
        options = {
            { description = "Enabled",  data = 2, hover = "All changes enabled." },
            { description = "No Nerf",  data = 1, hover = "No Lunar Grimoire nerf." },
            { description = "Disabled", data = 0, hover = "All changes disabled. Same as vanilla." } },
        default = 2
    },
    --BinaryConfig("apicultural notes", "Wickerbottom - Apicultural Notes",
    --"\"Apicultural Notes\" now adds 1 Honey to up to 10 Bee Boxes around. Doesn't work on Dusk, Night and/or Winter. Now takes a Honeycomb.", true),
    --BinaryConfig("applied horticulture", "Wickerbottom - Horti., Abridged",
    --"\"Horticulture, Abridged\" now takes 1 Leafy Meat, instead of 5 seeds.", true),
    --BinaryConfig("horticulture, expanded", "Wickerbottom - Horti., Expanded",
    --"\"Horticulture, Expanded\" now grows 20 plants, instead of 15. Now takes a Tree Jam, instead of a Feather Pencil.", true),
    --BinaryConfig("lunar grimoire", "Wickerbottom - Lunar Grimoire",
    --"\"Lunar Grimoire\" now has 4 uses and mutates things around you. Now takes 2 Moon Rocks and 2 Moon Shrooms.", true),
    --BinaryConfig("lux aeterna", "Wickerbottom - Lux and Redux",
    --"\"Lux Aeterna\" and \"Lux Aeterna Redux\" now both last longer. \"Lux Aeterna Redux\" now takes a Glow Berry, instead of a Feather Pencil. ", true),
    --BinaryConfig("on tentacles", "Wickerbottom - On Tentacles",
    --"On Tentacles now spawns friendly tentacles that die over time, and do not drop tentacle spots.", true),
    --BinaryConfig("the angler", "Wickerbottom - The Angler's",
    --"\"The Angler's Survival Guide\" now takes 2 Hardened Slip Bobbers, instead of 2 Wooden Ball Bobbers.", true),

    BinaryConfig("waxwell", "Maxwell", "Maxwell has mastered the summoning of shadowy gear.", true),
    {
        name = "wathgrithr_rework_",
        label = "Wigfrid - Rework",
        hover = "Reduced Wigfrids combat leeching, revamped skill tree, modified items, added more meaningful alignment choices.",
        options = {
            { description = "Enabled",                  data = 1, hover = "All changes enabled." },
            { description = "Enabled, Elding Restored", data = 3, hover = "All changes enabled. Cheat: Charged Elding Spear dash is free and repairs it." },
            { description = "Legacy",                   data = 2, hover = "Only the leeching nerf. Use with other rework mods." },
            { description = "Disabled",                 data = 0, hover = "All changes disabled. Same as vanilla." } },
        default = 1
    },
    BinaryConfig("wolfgang", "Wolfgang - Rework", "Wolfgang has a new skill tree, and mightiness is now a resource you spend to use special abilities.", true),
    BinaryConfig("winonaworker", "Winona - Faster Working",
        "Winona now scales her work/picking efficiency, and tool/weapon durability, off of her hunger level. Drains hunger when taking actions.",
        true),
    BinaryConfig("winonarose", "Winona - Fragile Rose", "Nerfs the fragile rose to not revive the player, instead preventing death when taking lethal damage.", true),
    BinaryConfig("winonafishing", "Winona - Catapult Fishing", "Nerfs catapult fishing. Instead of killing fishes, catapults now launch fish.", true),
    BinaryConfig("winona_items", "Winona - New Items",
        "Gives Winona a toolbox, Electrical Upgrade Kit and Powercells.", true),
    BinaryConfig("toolbox_tools", "Winona - Toolbox", "Allows tools to go in the Contraption Container.", false),
    {
        name = "warly_changes",
        label = "Warly",
        hover = "Extra stats from food, longer memory, harsher repeat penatlies, extra loot from inventory kills, and changes to Warly's items.",
        options = {
            { description = "Enabled",      data = 1, hover = "All changes enabled." },
            { description = "- Chef Pouch", data = 2, hover = "Reverts Chef Pouch to be a backpack again, instead of an inventory container.\nAll other Warly changes still apply." },
            { description = "Disabled",     data = 0, hover = "All changes disabled. Same as vanilla." } },

        default = 1
    },
    --[[BinaryConfig("warly_butcher_", "Warly - Butchering",
        "Warly is a certified butcher, he will get more resources from kills in his inventory.",
        true),
    BinaryConfig("warly_food_taste_", "Warly - Food Taste",
        "Warly gets increased stats from food, like Singleplayer. However, he remembers foods for 3 days instead of 2.",
        true),]]
    BinaryConfig("wortox", "Wortox",
        "A laundry list of Wortox changes, new skills.",
        true),
    --BinaryConfig("wortox_beesouls", "Wortox - Bee Souls", "Toggle wether or not bees have souls.", true),
    --{
    --name = "wortox",
    --label = "Wortox",
    --hover = "Wortox has different settings that change his characteristics.",
    --options = {
    --{ description = "SHOT",    data = "SHOT",   hover = "Souls heal over time." },
    --{ description = "Classic", data = "UMNERF", hover = "Less soul sources, less max health." },
    --{
    --description = "Apollo\'s",
    --data = "APOLLO",
    --hover = "Some buffs and nerfs to how Wortox's Souls and stats work. Birds and Butterflies are considered soulless."
    --},
    --{ description = "Vanilla", data = "off" } },
    --default =
    --"UMNERF"
    --},
    BinaryConfig("wormwood_extrafiredmg", "Wormwood - Extra Fire Damage",
        "Increases Wormwood's fire damage multiplier to 1.75x, from 1.25x and burn time from 4.3s to 6.6s", true),
    BinaryConfig("wormwood_plants", "Wormwood - Planting Sanity", "Increases the sanity loss from digging plants by 5.",
        true),
    BinaryConfig("wormwood_trapbuffs", "Wormwood - Trap Buffs",
        "Bramble traps do no player damage, reset when you are bloomed near them, and create multiple when crafted.",
        true),
    BinaryConfig("wormwood_photosynthesis", "Wormwood - SkillTree", "Enables changes to a few of the skills in Wormwood's tree.", true), --kept the name but this should be an overall skilltree config now for potential future changes
    BinaryConfig("wanda_nerf", "Wanda", "Tune down some of Wanda's scaling alarming clock damage. Does not affect dark swords.", false),
    SkipSpace(),

    ------------------------------
    -- Weather --
    ------------------------------
    Header("Weather & Seasons"),
    ------------------------------
    {
        name = "weatherhazard_autumn",
        label = "Start Date for Autumn weather",
        hover = "New Autumn weather occurs in the second year by default.\nThis currently only includes poisonous frogs.",
        options = {
            { description = "First Year",  data = 5 },  -- lowered in case someone has a diff starting season, or wants to suffer.
            { description = "Second Year", data = 70 },
            { description = "Third Year",  data = 120 } -- idk math yell at me if wrong
        },
        default = 70
    },
    BinaryConfig("toads", "Toads",
        "Sickly Toads replace Frogs in the second Autumn and occasionally release Spore Clouds on death.", true),
    -- BinaryConfig("acidrain", "Acid Rain", "After the First Year, Toadstool will grow poisionous mushtrees aboveground and pollute the world, making the rain acidic.", true),
    SkipSpace(),

    {
        name = "weatherhazard_winter",
        label = "Start Date for Winter weather",
        hover = "New Winter weather occurs in the first year, by default.",
        options = {
            { description = "First Year", data = 5 }, { description = "Second Year", data = 70 },
            { description = "Third Year", data = 120 } },
        default = 5
    },

    BinaryConfig("winter_burning", "Harder Burning",
        "Winter makes it so setting stuff alight takes more time, and also finish burning faster.", true),
    BinaryConfig("snowstorms", "Snowstorms",
        "Snowtorms impede on players' speed and vision if they are not protected. Snowstorms also causes snow to build up on structures, and Rimeweeds to spawn.",
        true),
    SkipSpace(),

    {
        name = "weatherhazard_spring",
        label = "Start Date for Spring weather",
        hover = "New Spring weather occurs in the first year, by default.",
        options = {
            { description = "First Year", data = 5 }, { description = "Second Year", data = 70 },
            { description = "Third Year", data = 120 } },
        default = 5
    },
    BinaryConfig("um_storms", "Tornadoes", "Tornadoes sweep across the land, bringing heavy rain and lightning!", true),
    {
        name = "um_storms_performance",
        label = "Tornadoes - Less Lag",
        hover = "Simplifies some of tornadoes' interactions with the world to help with performance for lower-end systems.",
        options = {
            { description = "Disabled",        data = "off",     hover = "Tornado does everything." },
            { description = "Reduced Effects", data = "reduced", hover = "Simplified interactions, doesn't work off-screen." },
            { description = "Minimal Effects", data = "minimal", hover = "Removes all direct non-player interactions." },
        },
        default = "off"
    },
    SkipSpace(),

    {
        name = "weatherhazard_summer",
        label = "Start Date for Summer weather",
        hover = "New Summer weather occurs in the first year, by default.",
        options =
        {
            { description = "First Year",  data = 22 },
            { description = "Second Year", data = 70 },
            { description = "Third Year",  data = 120 },
        },
        default = 22,
    },
    BinaryConfig("heatwaves", "Heat Waves",
        "Heat waves act as a summer counterpart to snowstorms.\nWildfires only happen during heatwaves at an intensified rate.",
        true),
    BinaryConfig("hotcaves", "Hotter Caves", "During Summer, caves are just hot enough to overheat you without any gear.",
        true),
    BinaryConfig("smog", "Smog",
        "Burning plants in summer releases large quantities of smoke. Meant to interact with heatwaves.", true),
    SkipSpace(),

    --[[ This section disabled until we actually use it.
------------------------------
-- Gamemode --
------------------------------
    Header("Gamemode"),
------------------------------
    {
        name = "gamemode",
        label = "Mode",
        hover = "Currently, there are no other modes.", --"Choose gamemode. 1) Original Uncompromising version (default settings). 2) Mod is enabled after first Fuelweaver is defeated. 3) Choose custom settings.",
        options =
        {
            {description = "Uncompromising", data = 0}, -- TODO: When this is selected, disable the below ones (gray them out)
            --{description = "Custom", data = 2}, --TODO: On custom, enable editing the below settings
        },
        default = 0,
    },
    SkipSpace(),
]]

    ------------------------------
    -- World Gen --
    ------------------------------
    Header("World Gen"),
    ------------------------------
    BinaryConfig("hoodedforest", "Hooded Forest",
        "Hooded Forest replaces the Moon Base forest, with brand new things to explore, including a new boss!", true),
    {
        name = "ghostwalrus",
        label = "Rusty Traps",
        hover = "The MacTusks forgot to pick up their traps and left them to rust.",
        options = {
            { description = "Enabled",              data = "enabled" },
            { description = "Enabled (No Respawn)", data = "norespawn", hover = "Traps don't respawn over time." },
            { description = "Disabled",             data = "disabled" } },
        default = "enabled"
    },
    BinaryConfig("rice", "Rice", "Rice spawns in swamp ponds.", true),
    BinaryConfig("trapdoorspiders", "Trapdoor Spiders",
        "Enables the spawning of Trapdoor Spider mounds on worldgen. Their dens are usually covered in a resource rich grass.",
        true),
    BinaryConfig("magma_caves", "Magma Caves", "Magma caves and its content. Gemology Forge is moved to the Ruins if disabled.", true),
    {
        name = "flooded_caves",
        label = "Flooded Caves",
        hover = "Lunar Grotto is reworked, with significantly wetter areas.",
        options = {
            {description = "Lunar Cave", data = "lunar_cave", hover = "Lunar Grotto & Flooded Caves appear the Humid Sinkhole in the Lunar Island"},
            {description = "Vanilla+", data = "cave", hover = "Lunar Grotto & Flooded Caves appear on connected to Blue Mushtree Forest"},
            {description = "Off", data = "off", hover = "Grotto remains unchanged."}
        },
        default = "lunar_cave"
    },
    SkipSpace(),

    ------------------------------
    -- Rats --
    ------------------------------
    Header("Rat Raids"),
    ------------------------------
    --BinaryConfig("itemcheck", "Item Score", "Equippable items and mole bait items increase the \'rat score\' value.",
    --true),

    {
        name = "rattimer",
        label = "Points",
        hover = "How many points are needed for a Rat Raid.",
        options = {
            { description = "Almost None (10)", data = 10 }, { description = "Half (4.800)", data = 4800 },
            { description = "Default (9.600)",  data = 9600 }, { description = "Double (19.200)", data = 19200 } },
        default = 9600
    },
    {
        name = "ratgrace",
        label = "Grace Period",
        hover = "Minimum grace period, during which Rats are unable to raid.",
        options = {
            { description = "No Grace Period",   data = 1 }, { description = "Low (15 Days)", data = 15 },
            { description = "Default (30 days)", data = 30 }, { description = "Higher (45 days)", data = 45 },
            { description = "Highest (60 days)", data = 60 } },
        default = 30
    },
    {
        name = "ratsnifftimer",
        label = "Sniffer Timer",
        hover = "The rate at which your base is checked for spoiled food and your world for Wild Burrows.",
        options = {
            { description = "Lower (1 Min.)",  data = 60 }, { description = "Default (2 Min.)", data = 120 },
            { description = "Higher (3 Min.)", data = 180 }, { description = "Highest (4 Min.)", data = 240 } },
        default = 120
    },
    SkipSpace(),

    -----------------------------
    -- Items and Structures --
    -----------------------------
    Header("Items and Structures"),
    -----------------------------
    BinaryConfig("inventory_backpacks", "Backpacks and Alikes", "When empty, backpacks can be stored in chests and inventories.", true),
    BinaryConfig("bath_heal", "Bath Bomb", "When used in Boilling Springs, bathing in it restores Max Health. A bit more expensive, and can only be made on Celestial Altar Tier.", true),
    BinaryConfig("infinite_blueprints_", "Blueprints", "Blueprints are no longer consumed when reading.", false),
    BinaryConfig("funcap_fun", "Funcap Rework", "Changes Funcaps to have a bone crushing surprise, aside from Lunar Funcap.", true),
    BinaryConfig("celestialitems_revert", "Celestial Altar Item Changes", "Glass tools can not be prototyped. Recipes are more expensive.", true),
    --BinaryConfig("ac_does_ac", "Air Conditioning Air Conditioner", "Air Conditioner works as a reverse furnace, cooling in a small area, and removes smog around it.", false),
    BinaryConfig("pocket_powertrip_", "Clothing Pockets", "Gives some underused dress items pockets.", true),
    BinaryConfig("compostoverrot", "Compost Replaces Rot", "Compost replaces Rot in most recipes. Keep in mind the Composting Bin is buffed.\nBooster Shots take Red Caps instead.", true),
    BinaryConfig("cookiecutterhat", "Cookie Cutter Hat",
        "Cookie Cutter Caps now reflects some damage back at the attacker.", true),
    {
        name = "electricalmishap",
        label = "Electrical Weapon Retune",
        hover = "Controls how electrical weapons (Bug Zapper and Morning Star) behave.",
        options = {
            {
                description = "Electrical Mishap",
                data = 1,
                hover = "Weapons can be charged with Lightning and Generators."
            },
            {
                description = "Classic",
                data = 2,
                hover = "Weapons can be refueled with certain electricity-related items."
            },
            { description = "Off", data = 0 } },
        default = 1
    },
    BinaryConfig("hambatnerf", "Ham Bat", "Spoils faster and minimum damage is lower.", true),
    BinaryConfig("disable_megaflare", "Hostile Flare", "Instead of spawning Deerclops, it makes seasonal bosses spawn earlier. Instead of a chance, it always spawn MacTusk and Pirate Raids.", true),
    BinaryConfig("townportal_rework", "Lazy Deserter Rework",
        "Makes the Lazy Deserter useful in singleplayer, by automatically harvesting nearby plants and objects.", true),
    BinaryConfig("cooldown_orangestaff", "Lazy Explorer",
        "Lazy Explorer loses durability similarly to a Whirly Fan. Telepoof doesn't waste durability and has cooldown, like Wanda's watches.",
        false),
    BinaryConfig("lifeamulet", "Life Giving Amulet Rework",
        "The Amulet won't revive ghosts, but it now interrupts death upon taking a fatal hit while wearing it.\nIts hunger > health conversion ticks much faster.",
        true),
    BinaryConfig("no4crafts", "No 4-Ingredient Recipes", "Changes all 4-ingredient recipes to use 3 instead.", false),
    BinaryConfig("passibleimpassibles", "Remove Collisions",
        "Removes collision from certain objects for QoL and remove cheeses.", true),
    BinaryConfig("telestaff_rework", "Purple Gem Items",
        "Many changes to items that are made with Purple Gems, including: Telelocator Staf, Telelocator Focus and Nightmare Amulet.", true),
    BinaryConfig("scalemailbuff", "Scalemail Buff", "Scalemail now spawns 3 Dimvaes to help you in combat.", true),
    BinaryConfig("scaledchestbuff", "Scaled Chest Buff",
        "Enabling this buffs Scaled Chest to 25 slots. Toggling with Scaled Chests existing in the world may cause a crash.",
        true),
    BinaryConfig("sewingkit", "Sewing Kit Rework",
        "Sewing Kit has DOUBLE uses, but repairs HALF value. Pairs very well with Clothing Degredation, lets you keep clothing in top shape more easily.",
        true),
    {
        name = "gotobed",
        label = "Sleeping Buff",
        hover = "Sleeping can heal max health loss. Siesta Lean-to cost to craft and cost to use nerfed.",
        options = {
            { description = "Default",  data = "default", hover = "Only heal max health loss if BELOW 25%." },
            { description = "Legacy",   data = "legacy",  hover = "Heal max health lost regardless of %." },
            { description = "Disabled", data = false } },
        default = "default"
    },
    {
        name = "sleepingbuff",
        label = "Sleeping Stat Speed",
        hover = "Increases the speed at which sleeping gives stats/drains hunger. Default 1.5x.",
        options = {
            { description = "2x Faster", data = 2 }, { description = "1.5x Faster", data = 1.5 },
            { description = "Vanilla",   data = 1 } },
        default = 1.5
    },
    BinaryConfig("insul_thermalstone", "Thermal Stone Rework",
        "Thermal Stones now have less insulation, but inherit some insulation from clothing.", true),
    BinaryConfig("cane_durability", "Walking Cane",
        "Walking Cane loses durability similarly to a Whirly Fan.",
        false),
    BinaryConfig("watering_thermal", "Watering Can Temperature",
        "Watering Cans don't reduce temperature, removing its exploit with Thermal Stones.", true),

    SkipSpace(),
    -----------------------------
    -- Food --
    -----------------------------
    Header("Food"),
    -----------------------------
    BinaryConfig("crockpotmonstmeat", "Monster Meat", "Enables the new Monster Lasagna recipe; you can only make non-monster recipes if the meat value is greater than monster value.", true),
    BinaryConfig("newrecipes", "New Recipes",
        "UM adds a few new Crockpot recipes,\nTurn this off if you're using mods that can cause overlap, such as HoF.",
        true),
    BinaryConfig("icecrockblocker", "Snowcones",
        "Snowcones prevent heavy use of Ice specifically in Crockpot dishes that don't call for it.", true),
    BinaryConfig("generalcrockblocker", "Trash Filler Blocker",
        "Heavy use of certain low quality Crockpot ingredients, such as Twigs, Ice, Buttefly Wings, and other inedibles will result in Wet Goop.",
        true),
    BinaryConfig("farmfoodredux", "Farmplot Food Redux",
        "Reallocates most dishes that involve Crock Pot foods. Typically a buff, but may exchange some stats.", true),
    BinaryConfig("sr_foodrebalance", "Fish Foods Rebalance", "Several fish based foods have their stats tweaked.", true),
    BinaryConfig("goodies_nerf", "Goodies Food Type Changes", "The food type of more avaliable Goodies were changed into either Veggie or Generic.", true),
    BinaryConfig("icecream_buff", "Ice Cream Buff", "Ice Cream now restores 100 sanity.", true),
    --BinaryConfig("meatball_", "Meatball Nerf", "Meatballs restore 50 hunger instead of 62.5.", false),
    --BinaryConfig("bonestew_nerf", "Meaty Stew Rework", "Makes meaty stew require 3.5 meat value to be cooked.", true),
    {
        name = "bonestew_nerf",
        label = "Meaty Stew Changes",
        hover = "Meaty Stew has harsher requirements.",
        options = {
            { description = "Bone Requirement", data = "bone_appetit", hover = "Makes Meaty Stew require 1 Bone Shard.\nA new dish will be cooked with 3 Meat instead." },
            { description = "3.5 Meat Value",   data = "meatier_stew", hover = "Makes Meaty Stew require 3.5 meat value to be cooked." },
            { description = "Disabled",         data = false,          hover = "Disabled." },
        },
        default = "bone_appetit"
    },
    --{
    --name = "perogi",
    --label = "Pierogi Recipe Nerf",
    --hover = "Pierogis require more veggies to cook.",
    --options = {
    --{ description = "1.5 Veggie Value", data = 1.5 }, { description = "2 Veggie Value", data = 2 },
    --{ description = "1 Veggie Value",   data = 1 }, { description = "Vanilla Value", data = 0.5 } },
    --default = 1.5
    --},
    --{
    --name = "more perishing",
    --label = "Increased Food Spoilage",
    --hover = "Food spoils faster. It's as simple as that.",
    --options = {
    --{ description = "Disabled(1x)", data = 1 }, { description = "1.5x", data = 1.5 },
    --{ description = "2x",           data = 2 }, { description = "2.5x", data = 2.5 },
    --{ description = "3x", data = 3 } },
    --default = 1.5
    --},
    BinaryConfig("um_icebox_tweaks", "Ice Box Tweaks", "The Ice Box now accepts any item that can be used in a Crock Pot.\n Ice/Salt Box have lower priority than Crock Pots when shift-clicking items.", true),
    BinaryConfig("beebox_nerf", "Honey Nerf", "Bee Boxes can only hold 2 Bees and deal damage to unprepared players. Honey stats reduced to one-third.", true),
    BinaryConfig("seeds", "Lowered Seeds Hunger", "Seeds have had their hunger lowered.", true),
    {
        name = "monster_eggs",
        label = "Monster Eggs",
        hover = "Birds now give Monster Eggs when fed Monster Meat.\nMonster Eggs are like Eggs, but have configurable monster value.",
        options = {
            { description = "Off",         data = 0 }, { description = "0.25 Monster", data = 0.25 },
            { description = "0.5 Monster", data = 0.5 }, { description = "1 Monster", data = 1 },
            { description = "1.5 Monster", data = 1.5 } },
        default = 1.5
    },
    BinaryConfig("monstersmallmeat", "Monster Morsel",
        "Small creatures like Spiders drop monster morsels instead of Monster Meat.", true),
    BinaryConfig("horriblefood", "More Horrible Foods",
        "More items are considered as the horrible food type.", true),
    BinaryConfig("mushroom_changes", "Mushroom Changes",
        "Mushroom Planter accepts more resources to replenish. Digging mushrooms now give spores, instead of caps. Mushtrees will give spores instead of caps when off-season.", true),
    BinaryConfig("rawcropsnerf", "Raw Crops Nerf",
        "Farm crops are nerfed in their base value when raw/cooked to incentivize using Crockpot recipes.", true),

    SkipSpace(),

    -----------------------------
    -- Monsters --
    -----------------------------
    Header("Monsters", false),
    -----------------------------
    Header("New Hounds"),
    BinaryConfig("firehound", "Fire Hound", "Red Hounds breath fire and ignite players on attack. Drop chance of red gem increased by 10%.", true),
    BinaryConfig("icehound", "Ice Hound", "Blue Hounds breath ice and freeze players on attack. Drop chance of blue gem increased by 10%.", true),
    BinaryConfig("glacialhounds", "Glacial Hounds", "Glacial Hounds are part of Hound waves.", true),
    BinaryConfig("lightninghounds", "Lightning Hounds", "Lightning Hounds are part of Hound waves.", true),
    BinaryConfig("magmahounds", "Magma Hounds", "Magma Hounds are part of Hound waves.", true),
    BinaryConfig("sporehounds", "Spore Hounds", "Spore Hounds are part of Hound waves.", true),

    --SkipSpace(),

    --Header("Wave Changes"),

    --[[ This section has overlap with a vanilla update.
    BinaryConfig("vargwaves", "Vargs in Hound Waves", "In the lategame, vargs will accompany hounds in houndwaves.", true),
    {
        name = "vargwaves grace",
        label = "Varg Grace Period.",
        hover = "Vargs cannot spawn in hound waves until this amount of days have passed.",
        options =
        {
            {description = "No grace period.", data = 0},
            {description = "20 days", data = 20},
            {description = "40 days", data = 40},
            {description = "60 days", data = 60},
            {description = "70 days", data = 70},
            {description = "80 days", data = 80},
            {description = "100 days", data = 100},
            {description = "120 days", data = 120},
            {description = "140 days", data = 140},
            {description = "160 days", data = 160},
            {description = "180 days", data = 180},
            {description = "200 days", data = 200},
        },
        default = 100,
    },
    {
        name = "vargwaves delay",
        label = "Delay Between Varg Spawns.",
        hover = "Vargs cannot spawn before this amount days have passed since the last Varg spawn.",
        options =
        {
            {description = "No grace period.", data = 0},
            {description = "5 days", data = 5},
            {description = "10 days", data = 10},
            {description = "15 days", data = 15},
            {description = "20 days", data = 20},
            {description = "25 days", data = 25},
            {description = "30 days", data = 30},
        },
        default = 15,
    },
]]
    SkipSpace(),

    Header("New Depths Worms"),
    BinaryConfig("depthseels", "Depths Eels", "Electrified Depths Eels join the Worm pack in Winter and Spring.", true),
    BinaryConfig("depthsvipers", "Depths Vipers", "Mysterious Depths Vipers join the Worm pack in Summer and Autumn.",
        true),
    SkipSpace(),

    Header("Bats"),
    --    BinaryConfig("hardbatilisks", "Harder Batilisks", "Batilisk's health is increased from 50 to 75, drops Wings less often than vanilla, and drops Monster Morsels.", true),
    BinaryConfig("adultbatilisks", "Adult Batilisks",
        "Adult Batilisks spawn under certain conditions instead of regular ones. They are harder, but have better loot on average.",
        true),
    BinaryConfig("batspooking", "Bat Sinkhole Evacuation",
        "Sinkholes will spawn all of their Bats as soon as they are regenerated, instead of slowly trickling out.", true),
    SkipSpace(),

    Header("Spiders"),
    BinaryConfig("alljumperspiders", "Regular Spiders Jump",
        "Normal Spiders leap similar to Spider Warriors.", true),
    BinaryConfig("spiderwarriorcounter", "Warrior Counter",
        "Warrior Spiders (and Depth Dwellers) perform a counter-attack when attacked (also lowers health to 300).", true),
    SkipSpace(),

    Header("New Ruins Monsters"),
    BinaryConfig("trepidations", "Ancient Trepidations",
        "Enabling this allows Trepidations to roam the halls of the ruins during the Nightmare Phase, seeking out the weak of mind.",
        true),
    BinaryConfig("nodespawn_trepidation", "Ancient Trepidations - Despawn",
        "Enabling this will prevent the Ancient Trepidation from despawning after the Nightmare Phase calms down.",
        false),
    BinaryConfig("amalgams", "Clockwork Amalgams",
        "Enabling this allows Pawns and Broken Clockwork piles to spawn Clockwork Amalgmas", true),
    BinaryConfig("pawns", "Clockwork Pawns",
        "Enabling this allows Pawns to patrol the depths of the caves, drawing unwanted attention to the foolish and lost.",
        true),
    SkipSpace(),

    Header("Misc Monsters"),
    BinaryConfig("bushcrabs_", "Bush Crabs", "Bush Crabs ambush the player when digging up berry bushes.", false),
    BinaryConfig("harder_krampus", "Harder Krampus", "Krampii now have a new attack, with knockback.", true),
    --BinaryConfig("kramped_buff", "No Naughtiness Decay", "Prevents naughtiness decay.", true),
    BinaryConfig("pigking_guards", "Pig King Guards",
        "Pig King now has neutral guards watching for any suspicious activity.", true),
    BinaryConfig("moon_bees", "Carrion Bees", "Carrion bees are aggressive lunar bees found on Lunar Island and during Moonstorms", true),
    --BinaryConfig("pollenmites", "Pollen Mites", "Pollen mites spawn in spring and quickly infest the nearby area.", false),
    SkipSpace(),

    Header("Standard Creatures"),
    {
        name = "butterfly_tweaks_",
        label = "Adjusted Butterflies",
        hover = "Butterflies are changed to even the playing field with respect to early game healing.",
        options = {
            {description = "Slippery", data = "unique"},
            {description = "Nerfed Stats", data = "stat_nerf"},
            {description = "Disabled", data = "nothing"}},
        default = "unique"
    },
    BinaryConfig("angry_werepigs", "Angry Werepigs", "Werepigs prioritize attacking over eating.", true),
    BinaryConfig("cowardfrogs", "Frog Anti-cheese", "Frogs flee from bosses to prevent cheesing.", true),
    BinaryConfig("harder_beefalo", "Harder Beefalo", "Beefalo ocasionally charge after a telegraph.", true),
    BinaryConfig("harder_koalefants", "Harder Koalefants", "Koalefants have brand new attacks and doubled health.", true),
    BinaryConfig("harder_pigs", "Harder Pigs", "Pigs have a new counter and charge attack.", true),
    BinaryConfig("hungryfrogs", "Hungry Frogs", "Frogs eat anything left on the floor.", true),
    BinaryConfig("walrus", "MacTusk", "MacTusk won't return home when in combat, has a counter attack and can throw traps. His drops chances are doubled.", true),
    BinaryConfig("mermtweaks", "Merm Tweaks", "Regular Merms can now leave their houses during winter, Merm Guards respawn slower. Allied Merms can cross shards and disconnect with you.", true),
    BinaryConfig("sharpshooter_monkeys_", "Sharpshooter Powder Monkeys", "Powder monkeys actually aim their cannons and fire at anything they may consider 'fun' shooting at.", false),
    BinaryConfig("fiendforcedmetodothis", "Slurtle Tweaks", "Slurtles attack faster, have less health and drop Shellmets more often.", true),
    BinaryConfig("angrypenguins", "Territorial Penguins", "Penguins will aggresively defend their land.", true),
    SkipSpace(),

    -----------------------------
    -- Bosses --
    -----------------------------
    Header("Bosses", false),
    -----------------------------
    Header("Additional Seasonal Giants"),
    --{
    --name = "goose_setting",
    --label = "Goose",
    --hover = "How Meese can appear.",
    --options = {
    --{ description = "ROG Moose", data = "ROG" },
    --{ description = "DST Goose", data = "DST" },
    --{ description = "Both Meese", data = "BOTH" }
    --},
    --default = "BOTH"
    --},
    --{
    --name = "mother_goose_spawn",
    --label = "Mother Goose - Spawn Date",
    --hover = "The year that Mother Goose can spawn.",
    --options = {
    --{ description = "Year 1 (Default)", data = 26 },
    --{ description = "Year 2",           data = 50 },    -- maybe???
    --{ description = "Year 3",           data = 50 * 2 } -- ???
    --},
    --default = 26
    --},
    BinaryConfig("wiltfly", "Wilting Dragonfly",
        "Dragonfly will now leave her arena during Summer and attack the player, similar to Reign of Giants' Dragonfly.",
        true),
    {
        name = "wiltfly_spawn",
        label = "Wilting Dragonfly - Spawn Date",
        hover = "The year that Wilting Dragonfly can spawn.",
        options = {
            { description = "Year 1 (Default)", data = 26 },
            { description = "Year 2",           data = 26 * 2 }, -- maybe???
            { description = "Year 3",           data = 26 * 3 }  -- ???
        },
        default = 26
    },
    SkipSpace(),

    Header("Giants & Bosses"),
    BinaryConfig("harder_deerclops", "Deerclops", "One of three different variants of Deerclops will spawn, replacing the vanilla version.", true),
    BinaryConfig("harder_bearger", "Harder Bearger",
        "Enabling this option grants Bearger more attacks, and will make Bearger more actively seek you out.", true),
    BinaryConfig("harder_moose", "Harder Goose",
        "Goose fight has more mechanics and has AOE.",
        true),
    BinaryConfig("harder_spider_queen", "Harder Spider Queen",
        "Spider Queens ocasionally spit web balls that trap players.", false),
    BinaryConfig("harder_leifs", "Harder Treeguard",
        "Enabling this option makes Treeguards attack in AoE, perform root attacks, inflict knockback, and summon Pinelings.", true),
    SkipSpace(),

    Header("Raid Bosses"),
    BinaryConfig("harder_lavae", "Dragonfly's Exploding Lavae",
        "Lavae will now leave exploding paste upon death, capable of destroying walls.", true),
    BinaryConfig("rework_minotaur", "Ancient Guardian Rework",
        "The Ancient Guardian's fight is expanded, including more attacks.", true),
    BinaryConfig("harder_beequeen", "Bee Queen Rework",
        "Bee Queen now has a variety of attacks utilizing new types of Bees.", true), -- lame! help!
    --BinaryConfig("reworked_ck", "Crab King Rework",
    --    "Crab King has his main attack altered, freeze removed, and some new mechanics.", true),
    BinaryConfig("reworked_eyes", "Eyes of Terror Rework",
        "Eye of Terror and the Twins have new attacks, inspired by their Terraria counterparts.", true),
    BinaryConfig("changed_shadow_pieces", "Shadow Pieces Rework",
        "Shadow Bishop has a different attack.", true),
    -- {
    -- name = "daywalker_spawn",
    -- label = "Daywalker Spawn Location",
    -- hover = "Daywalker can be customized to spawn on the surface or in the caves.",
    -- options = {
    -- { description = "Random", data = "random" },
    -- { description = "Caves", data = "caves" },
    -- { description = "Surface", data = "surface" } },
    -- default = "random"
    -- },
    SkipSpace(),

    Header("Health and Rewards", false),
    Header("Giants' Adjustments"),
    {
        name = "stalker_atrium_health_",
        label = "Ancient Fuelweaver's Health",
        hover = "Tweak Ancient Fuelweaver's Health and Reanimated Skeleton's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "vault_pillar_guard_health_",
        label = "Ancient Guard Tower's Health",
        hover = "Tweak Ancient Guard Tower's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },	
    {
        name = "minotaur_health_",
        label = "Ancient Guardian's Health",
        hover = "Tweak Ancient Guardian's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "antlion_health_",
        label = "Antlion's Health",
        hover = "Tweak Antlion's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "mutated_bearger_health_",
        label = "Armored Bearger's Health",
        hover = "Tweak Armored Bearger's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "bearger_health_",
        label = "Bearger's Health",
        hover = "Tweak Bearger's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "beequeen_health_",
        label = "Bee Queen's Health",
        hover = "Tweak Bee Queen's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "alterguardian_health_",
        label = "Celestial Champion's Health",
        hover = "Tweak Celestial Champion's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "crabking_health_",
        label = "Crab King's Health",
        hover = "Tweak Crab King's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "mutated_deerclops_health_",
        label = "Crystal Deerclops's Health",
        hover = "Tweak Crystal Deerclops Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "deerclops_health_",
        label = "Deerclops's Health",
        hover = "Tweak Deerclops's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "dragonfly_health_",
        label = "Dragonfly's Health",
        hover = "Tweak Dragonfly's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "eyeofterror_health_",
        label = "Eye of Terror's Health",
        hover = "Tweak Eye of Terror's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "sharkboi_health_",
        label = "Frostjaw's Health",
        hover = "Tweak Frostjaw's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "worm_boss_health_",
        label = "Great Depths Worm's Health",
        hover = "Tweak Great Depths Worm's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "hoodedwidow_health_",
        label = "Hooded Widow's Health",
        hover = "Tweak Hooded Widow's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "klaus_health_",
        label = "Klaus's Health",
        hover = "Tweak Klaus's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "malbatross_health_",
        label = "Malbatross's Health",
        hover = "Tweak Malbatross's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "toadstool_dark_health_",
        label = "Misery Toadstool's Health",
        hover = "Tweak Misery Toadstool's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "moonmaw_dragonfly_health_",
        label = "Moonmaw Dragonfly's Health",
        hover = "Tweak Moonmaw Dragonfly's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "moose_health_",
        label = "Moose's Health",
        hover = "Tweak DST Moose Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "daywalker_health_",
        label = "Nightmare Werepig's Health",
        hover = "Tweak Nightmare Werepig's and Scrappy Werepig's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "mutated_warg_health_",
        label = "Possesed Varg's Health",
        hover = "Tweak Possesed Varg's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "shadowpieces_health_",
        label = "Shadow Pieces's Health",
        hover = "Tweak Shadow Pieces's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "charlie_boss_health_",
        label = "Shrouded Queen's Health",
        hover = "Tweak Shrouded Queen's Health and Umbral Abomination's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },		
    {
        name = "toadstool_health_",
        label = "Toadstool's Health",
        hover = "Tweak Toadstool's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "twinofterror_health_",
        label = "Twins of Terror's Health",
        hover = "Tweak Twins of Terror's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "wagboss_robot_health_",
        label = "W.A.R.B.O.T.'s Health",
        hover = "Tweak W.A.R.B.O.T.'s Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "mock_dragonfly_health_",
        label = "Wilting Dragonfly's Health",
        hover = "Tweak Wilting Dragonfly's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    --{
    --name = "mothergoose_health_",
    --label = "ROG Goose's Health",
    --hover = "Tweak ROG Goose's Health to your liking!",
    --options = {
    --{ description = "Lowest (/4)",    data = 0.25 },
    --{ description = "Lowered (/2)",   data = 0.5 },
    --{ description = "Default",        data = 1 },
    --{ description = "Higher (x1.5)",  data = 1.5 },
    --{ description = "Highest (x2)",   data = 2 },
    --{ description = "Uncomp. (x3)",   data = 3 },
    --{ description = "Unrelent. (x4)", data = 4 } },
    --default = 1
    --},

    --    BinaryConfig("crabking_claws", "Crabking Fight Adjustment", "The Crabkings imposing claws now deal 500 damage to the king when killed.", false),
    SkipSpace(),
    Header("Small Giants' Adjustments"),
    {
        name = "lordfruitfly_health_",
        label = "Lord of the Fruit Flies's Health",
        hover = "Tweak Lord of the Fruit Flies's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "spiderqueen_health_",
        label = "Spider Queen's Health",
        hover = "Tweak Spider Queen's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },
    {
        name = "leif_health_",
        label = "Treeguard's Health",
        hover = "Tweak Treeguard's Health to your liking!",
        options = {
            { description = "Lowest (/4)",    data = 0.25, hover = "No extra drops." },
            { description = "Lowered (/2)",   data = 0.5,  hover = "No extra drops." },
            { description = "Default",        data = 1,    hover = "No extra drops." },
            { description = "Higher (x1.5)",  data = 1.5,  hover = "25% chance for each drop to be doubled." },
            { description = "Highest (x2)",   data = 2,    hover = "50% chance for each drop to be doubled." },
            { description = "Uncomp. (x3)",   data = 3,    hover = "All drops are doubled!" },
            { description = "Unrelent. (x4)", data = 4,    hover = "All drops are doubled! 50% chance for each drop to be tripled." } },
        default = 1
    },

    SkipSpace(),
    SkipSpace(),
    SkipSpace(),

    -----------------------------
    -- Experimental --
    -----------------------------
    Header("> Experimental <"),
    -----------------------------
    BinaryConfig("the_cooler_sacred_chest", "Ancient Chest Crafting Recipes",
        "Disable this if the Metheus puzzle in-game portion breaks. \nIt shouldn't, so please also file a bug report!",
        false),
    BinaryConfig("winonawackycats", "Experimental Winona Catapults",
        "Catapults no longer regenerate, have reduced health, and deal 34 AOE damage.", false),
    --BinaryConfig("wolfgang", "Experimental Wolfgang",
    --"Wolfgang gains mightiness based on hunger level. Hunger drain increases the longer mighty is maintained.", false),
    BinaryConfig("eyebrellarework", "Eyebrella Rework",
        "Eyebrella stats restored to Vanilla value, must be repaired with Milky Whites, 12 day durability. Isn't affected by clothing degradation.",
        false),
    --    BinaryConfig("MutExt_beta", "Mutation Extrapolation", "Eyes to lie, mouthes to blind, skin to shed.", false),
    --    BinaryConfig("shiversprites_enabled", "Shiversprites", "Something new waits out in the frozen tundra.", false),
    SkipSpace(),

    -----------------------------
    -- Legacy Options --
    -----------------------------
    --[[Header("> Legacy Options <"),
    -----------------------------
    -----------------------------
    {
        name = "flingo_setting",
        label = "Flingomatic Nerf",
        hover = "Pick the Flingomatic nerf you would like to play around.",
        options = {
            { description = "Fuel loss in use",  data = "Fuelmuncher" },
            { description = "No longer freezes", data = "Waterballs" }, { description = "None", data = "Newb" } },
        default =
        "Newb"
    },
    BinaryConfig("livingtree_legacy", "Angry Living Trees",
        "Living trees retaliate with a root whip when chopped.", false),
    BinaryConfig("durability", "Clothing Degradation",
        "Winter and Rain protection clothing items become less effective when their durability drops.", false),
    BinaryConfig("pinelings", "Pinelings",
        "Stumps will become pinelings if awoken by a treeguard, or if stumps are left for long enough.", false),
    BinaryConfig("hangyperds", "Starving Gobblers",
        "Gobblers are now more agressive and will attempt to take berries out of the player's inventory.", false),
    BinaryConfig("uncool_chester_", "Ther. Stone Snow Chester Nerf",
        "Snow Chester will no longer freeze Thermal Stones.", false),
    BinaryConfig("woodie_wet_goose", "Weregoose Wetness", "Weregoose gains wetness when over water.", false),
    BinaryConfig("cave_clops", "[BROKEN] Cave Deerclops",
        "During winter, Deerclops can break through the cave ceiling to reach you.", false),
    {
        name = "boss_resistance_",
        label = "[BROKEN] Dynamic Boss Res.",
        hover = "Some bosses have increasing resistance against multiple players",
        options = {
            {
                description = "Dynamic",
                hover = "Bosses change their resistance based on hits taken.",
                data = 1
            },
            {
                description = "Static",
                hover = "Bosses change their resistance based on nearby players.",
                data = 2
            },
            { description = "Disabled", data = false },
        },
        default = false,
    },
    BinaryConfig("wormwood_fire", "[BROKEN] Extra Flamable Wormwood", "Wormwood is highly flameable, like in Hamlet.",
        false),
    BinaryConfig("hayfever_disable", "[BROKEN] Hayfever",
        "Hayfever makes a return from Hamlet, but tweaked so it doesn't make you want to die. Prevent sneezing with antihistamines and certain hats.",
        false),
    BinaryConfig("moon_transformations", "[BROKEN] Moon Transfor.",
        "Certain things transform under the dim light of the full \"Moon\".", false),
    SkipSpace(),]]
    -----------------------------
    -- Dev Tools --
    -----------------------------
    Header("> Dev Tools <"),
    -----------------------------
    BinaryConfig("announce_basestatus", "[DEV] Announce Ratsniffer",
        "[Developer Tool] Prints the exact rat sniff values to chat to be viewed in real time.", false),
    BinaryConfig("_uncompromising_spawnprotection", "Improved Spawnprotection",
        "Spawnprotection triggers more often and for longer, more likely to save laggy players in transition.", true),
    --    BinaryConfig("chartest_tools", "[DEV] Character Tools","[Developer Tool] Certain characters spawn with items that help test their mechanics.",false),
    SkipSpace(),

    -----------------------------
    -- Super Sekrit Settings --
    -----------------------------
    Header("> Super Sekrit Settings <", false),
    -----------------------------
    Header("PROCEED WITH CARE", false),
    Header("󰀊 ROLLBACK CITY 󰀊"),

    -- Hi data miners!
    -- I will not explain what's going on below!
    -- Mara =)

    --    Header("General"),
    --  BinaryConfig("all_must_be_gathered", "All must be gathered", "Before you can proceed...", true),
    BinaryConfig("um_shave_mode", "Shave Together Mode", "Tired of the normal gameplay loop? Enable for a more razorful experience!", false),
    BinaryConfig("um_shrink", "Don't Shrink", "Shrink when losing Health / Hunger, become flat when insane.", false),
    BinaryConfig("um_advertisements", "Fun Mode", "Enables FUN new messages for an enhanced experience!", false),
    BinaryConfig("maraboss_bottomtext", "JUDGEMENT", "Enables a particular lunar mutation. Yup!", false),
    BinaryConfig("uncompromising_1hp", "MLG 1 HKO", "Canis has wrought your Doom.", false),
    --    BinaryConfig("boat_go_vroom", "Boat Tweak", "Allows greater player agency in directing boats.", false),
    --    BinaryConfig("self_combusting_traps", "Burningable Traps", "Back by unpopular demand! Conceptually expanded.", false),
    --    BinaryConfig("rat_arson", "Illegalize Rats", "Rats are now illegal. Please inform them of this.", false),
    SkipSpace()

    --    Header("Character Additions"),
    --    BinaryConfig("wigfrid_peak_performance", "Wigfrid Performance Buff", "Buffs Wigfrid's performance in general.", false),
    --    BinaryConfig("winky_eat_books", "Winky Books", "Winky can now eat books to obtain their(?) knowledge.", false),
    --    BinaryConfig("wathom_inhaler_real", "Wathom UnNerf", "Fixed Wathom's inhaler.", false),
    --    BinaryConfig("postthefunnytombstone", "Wathom Death Mode", "Made Wathom's death more impactful.", false),
    --    BinaryConfig("wixiegun_uno_reverse", "Wixie Gun", "For her neutral special...", false),
    --    BinaryConfig("hyuyu_that", "HyuYIRP", "Hyuyu is over. We finally did it.", false),
    --    BinaryConfig("wolfgang_commits_golf_emoji", "Golfwang", "SWOOSH", false),
    --    BinaryConfig("addedsupremecalamitas", "Added Supreme Calamitas", "Added Supreme Calamitas.", false),
    --    SkipSpace(),

    -----------------------------
    -- Secret Secret --
    -----------------------------
    --    Header("Secret Secret"),
    --    BinaryConfig("its_getting_hot_in_here", "The Hot Wind Blowing", " https://www.youtube.com/watch?v=fq3abPnEEGE ", false),
    --    SkipSpace(),

}

presets = {
    { --Compromising
        name = "Not-so-Uncompromising Mode",
        hover = "Difficulty-only/nerfs disabled. Preserves all content & most reworks. Pushes UM seasonal content to year 2/3.",
        values = {
            armorrework = false,
            no_winter_growing_ = false,
            nightterrors = false,
            beefalo_nerf = false,
            maxhpdeath = false,
            maxhphitters = false,
            maxhungerdamage = false,
            maxtempdamage = false,
            compromising_vortex = true,
            foodregen = false,
            harder_shadows = false,
            dreadeyes_allowed = false,
            creepingfear_allowed = false,
            wathom_ampvulnerability = 2,
            wathom_armordamage = false,
            wx78 = false,
            wickerbottom_changes = 1,
            wathgrithr_rework_ = 3,
            winonarose = false,
            winonafishing = false,
            wormwood_extrafiredmg = false,
            wormwood_plants = false,
            wanda_nerf = false,
            weatherhazard_autumn = 120,
            weatherhazard_winter = 70,
            winter_burning = false,
            weatherhazard_spring = 70,
            um_storms_performance = "minimal",
            weatherhazard_summer = 120,
            hotcaves = false,
            smog = false,
            rattimer = 19200,
            ratgrace = 60,
            celestialitems_revert = false,
            hambatnerf = false,
            lifeamulet = false,
            passibleimpassibles = false,
            insul_thermalstone = false,
            watering_thermal = false,
            crockpotmonstmeat = false,
            icecrockblocker = false,
            generalcrockblocker = false,
            goodies_nerf = false,
            bonestew_nerf = false,
            beebox_nerf = false,
            seeds = false,
            monster_eggs = 0,
            rawcropsnerf = false,
            firehound= false,
            icehound =false,
            batspooking = false,
            alljumperspiders = false,
            butterfly_tweaks_ = "nothing",
            angry_werepigs = false,
            cowardfrogs = false,
            harder_beefalo = false,
            hungryfrogs = false,
            walrus = false,
            fiendforcedmetodothis = false,
            angrypenguins = false,
            wiltfly_spawn = 26 * 3, --y3 because y2 would have moonmaw instead.
            harder_lavae = false,
        }
    }
}

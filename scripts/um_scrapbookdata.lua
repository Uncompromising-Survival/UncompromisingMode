-- for reference of what kind of data goes here, take a look at vanilla scripts/screens/redux/scrapbookdata
local function CreateCursedItemData(name, build, bank, anim, extra_data)
    local data = {
        name = name,
        prefab = name,
        subcat = "veteranscurse",
        type = "item",
        tex = name .. ".tex",
        build = build or name,
        bank = bank or name,
        anim = anim or "idle",
        notes = { cursed_item = true }
    }

    if extra_data ~= nil then
        for k, v in pairs(extra_data) do
            data[k] = v

            if k == "deps" then
                table.insert(data.deps, "veteranshrine")
            end
        end
    end

    return data
end

--for things with standard name/prefab/build/bank/anim
---@param name string The prefab name. Also defaults to the build, bank and actual name
---@param type string The type. Can be "item", "creature", "POI", "gemology", "thing", "giant" or "food". Defaults to "thing".
---@param anim string? The anim to be played, defaults to "idle"
---@param data {stacksize:integer,burnable:boolean,name:string,tex:string,type:string,foodtype:string,hungervalue:number,healthvalue:number,sanityvalue:number,perishable:number,prefab:string,build:string,subcat:string,sanityaura:number,health:integer,damage:number|string,planardamage:number,weapondata:number,areadamage:number,planarareadamage:number,weaponrange:number,absorb_percent:number,animoffsetx:number,animoffsety:number,use_bg:boolean,craftingprefab:string,fuelvalue:integer,fueltype:string,workable:string,specialinfo:string,dapperness:number,snowmandecor:boolean,symbolcolours:table,deps:string[],notes:table}? Additional data
function CreateBasicEntry(name, type, anim, data)
    local _data = {
        name = name,
        prefab = name,
        type = type or "thing",
        tex = name .. ".tex",
        build = name,
        bank = name,
        anim = anim or "idle",
    }

    if type ~= "item" and type ~= "food" and type ~= "gemology" then
        data.use_bg = true
    end

    if data then
        _data = MergeMaps(_data, data)
    end
    return _data
end

local data = {
    -- some examples. Does not include every field.
    --[[
    alterguardian_phase4_lunarrift = {name="alterguardian_phase4_lunarrift", tex="alterguardian_phase4_lunarrift.tex", subcat="gestalt", type="giant", prefab="alterguardian_phase4_lunarrift", sanityaura=1.6666666666667, health=16000, damage=168.75, planardamage=35, build="wagboss_lunar", bank="wagboss_lunar", anim="scrapbook", symbolcolours={{"lb_glow", "1", "1", "1", "0.375"}}, deps={"gears", "lunar_seed", "purebrilliance", "sketch", "trinket_6", "wagstaff_item_1", "wagstaff_item_2"}, notes={lunar_aligned=true}},
    alterguardianhat = {name="alterguardianhat", tex="alterguardianhat.tex", subcat="hat", type="item", prefab="alterguardianhat", build="hat_alterguardian", bank="alterguardianhat", anim="anim", dapperness=0.16666666666667, snowmandecor=true, deps={"alterguardianhatshard"}},
    alterguardianhatshard = {name="alterguardianhatshard", tex="alterguardianhatshard.tex", type="item", prefab="alterguardianhatshard", build="alterguardianhatshard", bank="alterguardianhatshard", anim="idle"},
    amulet = {name="amulet", tex="amulet.tex", subcat="clothing", type="item", prefab="amulet", finiteuses=20, build="amulets", bank="amulets", anim="redamulet", dapperness=0.033333333333333, deps={"goldnugget", "nightmarefuel", "redgem"}, specialinfo="REDAMULET"},
    anchor = {name="anchor", tex="anchor.tex", subcat="seafaring", type="thing", prefab="anchor", build="boat_anchor", bank="boat_anchor", anim="untethered_idle_loop", workable="HAMMER", burnable=true, deps={"anchor_item", "boards", "cutstone", "rope"}},
    anchor_item = {name="anchor_item", tex="anchor_item.tex", subcat="seafaring", type="item", prefab="anchor_item", build="seafarer_anchor", bank="seafarer_anchor", anim="idle", fueltype="BURNABLE", fuelvalue=180, burnable=true, deps={"anchor", "boards", "cutstone", "rope"}},
    battlesong_shadowaligned = {name="battlesong_shadowaligned", tex="battlesong_shadowaligned.tex", subcat="battlesong", type="item", prefab="battlesong_shadowaligned", build="battlesongs", bank="battlesongs", anim="battlesong_shadowaligned", fueltype="BURNABLE", fuelvalue=15, burnable=true, craftingprefab="wathgrithr", deps={"featherpencil", "horrorfuel", "papyrus"}},
    ]]
    -- cursed items
    veteranshrine = { name = "veteranshrine", tex = "veteranshrine.tex", type = "POI", prefab = "veteranshrine", build = "veteranshrine", bank = "veteranshrine", anim = "idle", subcat = "veteranscurse", use_bg = true },

    cursed_antler = CreateCursedItemData("cursed_antler", nil, nil, nil, { weapondamage = "34-66", areadamage = 34, deps = { "boneshard", "deerclops" } }),
    crystal_cursed_antler = CreateCursedItemData("crystal_cursed_antler", nil, nil, nil, { weapondamage = 34, planardamage = "17-116", areadamage = "34", planarareadamage = 17, deps = { "boneshard", "purebrilliance", "mutateddeerclops" } }),
    beargerclaw = CreateCursedItemData("beargerclaw", nil, nil, nil, { areadamage = "20-60", weaponrange = 20, deps = { "boneshard", "bearger", "furtuft" } }), --toolactions = {"DIG"} toolactions looks wierd without  finiteuses
    slobberlobber = CreateCursedItemData("slobberlobber", nil, nil, nil, { weapondamage = "20/0.6s", weaponrange = 15, deps = { "meat", "dragon_scales", "dragonfly", "mock_dragonfly" } }),
    feather_frock = CreateCursedItemData("feather_frock", "featherfrock_ground", "featherfrock_ground", "anim", { weapondamage = "10-50", deps = { "goose_feather", "moose", "feather_robin", "feather_robin_winter", "feather_crow", "feather_canary", "malbatross_feather" } }),
    gore_horn_hat = CreateCursedItemData("gore_horn_hat", "hat_gore_horn", "hat_gore_horn", nil, { weapondamage = 200, deps = { "minotaur", "nightmarefuel" }, animoffsetx = -30 }),
    klaus_amulet = CreateCursedItemData("klaus_amulet", "amulet_klaus", "amulet_klaus", "klausamulet", { deps = { "klaus", "goldnugget", "nightmarefuel" }, absorb_percent = 0.3,armor = "INDESTRUCTIBLE", }),
    crabclaw = CreateCursedItemData("crabclaw", "cursedcrabclaw", "cursedcrabclaw", nil, { weapondamage = "40-60", deps = { "meat", "rocks", "crabking", "redgem", "bluegem", "purplegem", "yellowgem", "greengem", "orangegem", "opalpreciousgem" } }),
    um_beegun = CreateCursedItemData("um_beegun", nil, nil, nil, { weapondamage = 10, weaponrange = 14, deps = { "beequeen", "honeycomb", "royal_jelly" } }),
    silksack = CreateCursedItemData("silksack", "swap_silksack", "swap_silksack", nil, { deps = { "silken_bundle", "silk", "hoodedwidow" } }),
    um_moonfly_lantern = CreateCursedItemData("um_moonfly_lantern", nil, nil, "idle_loop", { weapondamage = 17, deps = { "moonmaw_dragonfly", "moonglass", "moonglass_charged", "moonrocknugget" } }),

    --curse-related/adjacent
    --crabclaw gems are in additions file.
    bulletbee = { name = "bulletbee", tex = "bulletbee.tex", subcat = "insect", type = "creature", prefab = "bulletbee", health = 10, damage = 10, stacksize = 20, build = "bulletbee_build", bank = "bee", anim = "idle", animoffsety = 150, perishable = 960, workable = "NET", deps = { "beemine", "um_beegun" }, use_bg = true },
    silken_bundle = { name = "silken_bundle", tex = "silken_bundle_large.tex", type = "item", prefab = "silken_bundle", build = "um_silken_bundle", bank = "um_silken_bundle", anim = "idle_large", burnable = true, deps = { "ash", "silk", "silksack" } },

    --bosses
    hoodedwidow = { name = "hoodedwidow", sanityaura = -TUNING.SANITYAURA_HUGE, tex = "hoodedwidow.tex", type = "giant", prefab = "hoodedwidow", health = TUNING.DSTU.WIDOW_HEALTH, damage = "75-150", build = "widow1", bank = "widow", anim = "idle", deps = { "widowsgrasp", "monstermeat", "widowshead", "spider" }, use_bg = true },
    moonmaw_dragonfly = { name = "moonmaw_dragonfly", sanityaura = TUNING.SANITYAURA_HUGE, tex = "moonmaw_dragonfly.tex", type = "giant", prefab = "moonmaw_dragonfly", health = TUNING.DSTU.MOONFLY_HEALTH, damage = "75-150", build = "moonmaw_dragonfly", bank = "moonmaw_dragonfly", anim = "idle", deps = { "meat", "glass_scales", "moonglass_geode", "moonmaw_lavae" }, use_bg = true, notes = { lunar_aligned = true } },
    mock_dragonfly = { name = "mock_dragonfly", sanityaura = -TUNING.SANITYAURA_HUGE, tex = "mock_dragonfly.tex", type = "giant", prefab = "mock_dragonfly", health = TUNING.DSTU.WILTFLY_HEALTH, damage = "75-150", build = "dragonfly_fire_build", bank = "dragonfly", anim = "idle", deps = { "dragon_scales", "meat" }, use_bg = true },
    --different icon for mock_dragonfly so they're distinguished from normal dfly

    --widow-related
    widowsgrasp = { name = "widowsgrasp", tex = "widowsgrasp.tex", weapondamage = TUNING.DSTU.WIDOWSGRASP_DAMAGE, finiteuses = TUNING.DSTU.WIDOWSGRASP_USES, type = "item", prefab = "widowsgrasp", build = "widowsgrasp", bank = "widowsgrasp", anim = "idle", deps = { "hoodedwidow", "webbedcreature" } },
    widowshead = { name = "widowshead", tex = "widowshead.tex", type = "item", perishable = 7.5 * TUNING.PERISH_TWO_DAY, prefab = "widowshead", build = "hat_widowshead", bank = "catcoonhat", anim = "anim", deps = { "hoodedwidow" }, animoffsety = -10 },
    webbedcreature = { name = "webbedcreature", tex = "webbedcreature.tex", type = "creature", prefab = "webbedcreature", build = "wackycocoons", bank = "wackycocoons", anim = "idle_medium_scrapbook", deps = { "hoodedwidow", "widowsgrasp" }, use_bg = true },
    spider_trapdoor_hooded = { name = "spider_trapdoor_hooded", tex = "spider_trapdoor_hooded.tex", subcat = "spider", type = "creature", prefab = "spider_trapdoor_hooded", sanityaura = -0.66666666666667, health = 400, damage = 34, build = "spider_trapdoor_hooded", bank = "spider", anim = "idle", perishable = 2400, deps = { "monstermeat", "silk", "spidergland", "hoodedwidow" }, use_bg = true },

    --moonmaw
    armor_glassmail = { name = "armor_glassmail", tex = "armor_glassmail.tex", subcat = "armor", type = "item", prefab = "armor_glassmail", armor = 945, absorb_percent = 0.7, build = "armor_glassmail", bank = "armor_glassmail", anim = "anim", deps = { "glass_scales", "moonglass_charged", "moon_altar_cosmic" } },
    glass_scales = { name = "glass_scales", tex = "glass_scales.tex", type = "item", prefab = "glass_scales", stacksize = 10, build = "glass_scales", bank = "glass_scales", anim = "idle", animoffsetx = -10 },
    moonglass_geode = { name = "moonglass_geode", tex = "moonglass_geode.tex", type = "item", prefab = "moonglass_geode", build = "moonglass_geode", bank = "moonglass_geode", anim = "idle", workable = "MINE", deps = { "moonglass_charged" } },
    moonmaw_lavae = { name = "moonmaw_lavae", tex = "moonmaw_lavae.tex", type = "creature", prefab = "moonmaw_lavae", health = 250, damage = 50, build = "moonmaw_lavae", bank = "moonmaw_lavae", anim = "hover", use_bg = true },

    --bee queen
    um_beeguard_seeker = { name = "um_beeguard_seeker", tex = "um_beeguard_seeker.tex", subcat = "insect", type = "creature", prefab = "um_beeguard_seeker", health = 180 * 0.5, damage = 15, build = "fatbee_guard_build", bank = "bee_guard", anim = "idle", animoffsety = 100, deps = { "beequeen", "stinger" }, use_bg = true },
    um_beeguard_shooter = { name = "um_beeguard_shooter", tex = "um_beeguard_shooter.tex", subcat = "insect", type = "creature", prefab = "um_beeguard_shooter", health = 180 * 0.5, damage = 15, build = "bulletbee_guard", bank = "bee_guard", anim = "idle", animoffsety = 100, deps = { "beequeen", "stinger" }, use_bg = true },
    um_beeguard_blocker = { name = "um_beeguard_blocker", tex = "um_beeguard_blocker.tex", subcat = "insect", type = "creature", prefab = "um_beeguard_blocker", health = 180 * 15, damage = 15, build = "hivehead_bee_guard", bank = "bee_guard", anim = "idle", animoffsety = 100, deps = { "beequeen", "stinger" }, use_bg = true },


    -- lunar/grotto
    --um_scrapper



    um_bee_moon = { name = "um_bee_moon", tex = "um_bee_moon.tex", subcat = "insect", type = "creature", prefab = "um_bee_moon", health = 250, damage = 34, stacksize = 20, build = "um_bee_moon", bank = "um_bee_moon", anim = "idle", perishable = 960, workable = "NET", deps = { "um_meathoney", "houndstooth" }, notes = { lunar_aligned = true }, use_bg = true },
    um_beehive_moon = CreateBasicEntry("um_beehive_moon", "thing", "idle", {
        health = 900,
        deps = { "um_bee_moon", "um_meathoney", "um_meatcomb" },
        use_bg = true,
    }),

    um_astral_projector = { name = "um_astral_projector", tex = "um_astral_projector.tex", subcat = "structure", type = "thing", prefab = "um_astral_projector", build = "um_archives_projectinator", bank = "um_archives_projectinator", anim = "idle", workable = "HAMMER", deps = { "um_astral_projector_target", "purplemooneye", "thulecite", "moonrocknugget" } },
    um_astral_projector_target = { name = "um_astral_projector_target", tex = "um_astral_projector_target.tex", subcat = "structure", type = "thing", prefab = "um_astral_projector_target", build = "um_archives_receptionator", bank = "um_archives_receptionator", anim = "idle", workable = "HAMMER", deps = { "moonglass", "thulecite", "moonrocknugget" } },

    um_meathoney = CreateBasicEntry("um_meathoney", "food", nil, { healthvalue = 3, hungervalue = 9.8, sanityvalue = -10, foodtype = "MEAT", perishable = TUNING.PERISH_SUPERSLOW, stacksize = 40, deps = { "spoiled_food" } }),
    um_meatcomb = CreateBasicEntry("um_meatcomb", "item", nil, { stacksize = 20 }),
    um_hat_bee_moon = { name = "um_hat_bee_moon", tex = "um_hat_bee_moon.tex", subcat = "hat", type = "item", prefab = "um_hat_bee_moon", build = "um_hat_bee_moon", bank = "catcoonhat", anim = "anim", perishable = 3 * TUNING.PERISH_TWO_DAY, insulator = TUNING.INSULATION_SMALL, insulator_type = "winter", dapperness = TUNING.CRAZINESS_SMALL, fueltype = "BURNABLE", fuelvalue = TUNING.LARGE_FUEL, snowmandecor = true, deps = { "um_bee_moon", "spoiled_food", "silk", "um_meathoney", "researchlab2" } },
    um_eyebalm = CreateBasicEntry("um_eyebalm", "item", nil, { stacksize = 40, deps = { "um_meatcomb", "um_meathoney", "mosquitosack", "researchlab2" } }),
    um_backpack_amuletuse = CreateBasicEntry("um_backpack_amuletuse", "item", nil, { deps = { "um_tentaclespot_moon", "um_gemologypurplegem2", "goldnugget", "moon_altar_cosmic" } }),
    um_beemine_moon_item = { name = "um_beemine_moon_item", tex = "um_beemine_moon_item.tex", prefab = "um_beemine_moon_item", type = "item", subcat = "weapon", anim = "idle", bank = "um_beemine_moon", build = "um_beemine_moon" },
    um_bomb_moon = { name = "um_bomb_moon", tex = "um_bomb_moon.tex", subcat = "weapon", type = "item", prefab = "um_bomb_moon", stacksize = 20, weapondamage = "49.5-450", weaponrange = 10, build = "um_bomb_moon", bank = "um_bomb_moon", anim = "idle", deps = { "um_tentaclespot_moon", "wagpunk_bits", "moonglass", "researchlab2" } },

    shockworm = { name = "shockworm", tex = "shockworm.tex", type = "creature", prefab = "shockworm", speechstatus = "WORM", sanityaura = -0.41666666666667, health = 900, damage = 75, animpercent = 27 / 82, build = "shockworm", bank = "shockworm", anim = "atk", pickable = true, deps = { "monstermeat", "moonglass", "zaspberry" }, notes = { lunar_aligned = true }, use_bg = true },
    zaspberry_plant = { name = "zaspberry_plant", tex = "zaspberry_plant.tex", type = "thing", prefab = "zaspberry_plant", build = "shockworm", bank = "shockworm", animoffsetx = -25, anim = "berry_idle", use_bg = true, pickable = true, deps = { "zaspberry_lesser" } },
    zaspberry_lesser = { name = "zaspberry_lesser", tex = "zaspberry_lesser.tex", prefab = "zaspberry_lesser", type = "food", stacksize = 10, fueltype = "WORMLIGHT", bank = "zaspberry", build = "zaspberry", anim = "idle_lesser", foodtype = "VEGGIE", fuelvalue = TUNING.MED_FUEL, healthvalue = TUNING.HEALING_SMALL * 2, hungervalue = TUNING.CALORIES_SMALL, sanityvalue = -TUNING.SANITY_MED, perishable = TUNING.PERISH_MED, deps = { "zaspberry_plant", "spoiled_food" } },
    zaspberry = { name = "zaspberry", tex = "zaspberry.tex", prefab = "zaspberry", type = "food", stacksize = 10, fueltype = "WORMLIGHT", bank = "zaspberry", build = "zaspberry", anim = "idle", foodtype = "VEGGIE", fuelvalue = TUNING.LARGE_FUEL * 1.33, healthvalue = TUNING.HEALING_MED, hungervalue = TUNING.CALORIES_MED, sanityvalue = -TUNING.SANITY_MED, perishable = TUNING.PERISH_MED, deps = { "shockworm", "spoiled_food" } },

    um_tentaclespot_moon = { name = "um_tentaclespot_moon", tex = "um_tentaclespot_moon.tex", type = "item", prefab = "um_tentaclespot_moon", stacksize = 20, build = "um_tentaclespot_moon", bank = "um_tentaclespot_moon", anim = "idle", fueltype = "BURNABLE", fuelvalue = TUNING.SMALL_FUEL, burnable = true },
    um_tentaclespike_moon = CreateBasicEntry("um_tentaclespike_moon", "item", "idle", {
        weaponrange = 16,
        weapondamage = 20,
        areadamage = 20,
        stacksize = TUNING.STACK_SIZE_SMALLITEM
    }),

    um_detonator = CreateBasicEntry("um_detonator", "item", "idle", {
        bank = "winona_remote",
        finiteuses = 1000
    }),

    um_mushroom_moon = CreateBasicEntry("um_mushroom_moon", "thing", "idle_lunar", {
        build = "lunar_mushroom",
        bank = "lunarmushroom",
        burnable = true,
        use_bg = true,
        deps = { "moon_cap", "moon_cap_cooked" }
    }),

    um_tentacle_moon = CreateBasicEntry("um_tentacle_moon", "creature", "idle_land", {
        build = "um_lunartentacle",
        bank = "um_lunartentacle",
        health = TUNING.TENTACLE_HEALTH,
        damage = "20-34",
        sanityaura = -TUNING.SANITYAURA_MED,
        deps = { "monstermeat", "um_tentaclespike_moon", "cave_banana", "um_tentaclespot_moon" },
        use_bg = true
    }),
    um_reeds_lunar = CreateBasicEntry("um_reeds_lunar", "thing", "idle", {
        workable = "CHOP",
        burnable = true,
        deps = { "cutreeds", "cutgrass" }
    }),

    cave_entrance_moon = { name = "cave_entrance_moon", tex = "cave_entrance_moon.tex", type = "POI", prefab = "cave_entrance_moon", build = "cave_entrance_moon", bank = "cave_entrance_moon", anim = "full", workable = "MINE", deps = { "molebat", "flint", "moonrocknugget", "rocks" }, use_bg = true },


    --hooded forest
    hoodedtrapdoor = { name = "hoodedtrapdoor", tex = "hoodedtrapdoor.tex", type = "thing", prefab = "hoodedtrapdoor", build = "rock_flipping_moss", bank = "flipping_rock", anim = "idle", workable = "MINE", deps = { "rocks", "spider_trapdoor_hooded" }, use_bg = true },
    giant_blueberry = { name = "giant_blueberry", tex = "giant_blueberry.tex", type = "food", prefab = "giant_blueberry", stacksize = 20, hungervalue = 18.8, healthvalue = 1, sanityvalue = 0, foodtype = "VEGGIE", build = "blueberry", bank = "blueberry", anim = "idle", perishable = TUNING.PERISH_FAST * 2, deps = { "spoiled_food", "blueberryplant" } },
    blueberryplant = { name = "blueberryplant", tex = "blueberryplant.tex", type = "thing", prefab = "blueberryplant", build = "blueberryplant", bank = "blueberryplant", anim = "idle1", burnable = true, workable = "SHOVEL", deps = { "ice" }, use_bg = true, animoffsetx = -15 },
    um_giant_tree = { name = "um_giant_tree", tex = "giant_tree.tex", type = "thing", prefab = "um_giant_tree", build = "um_hoodedtree", bank = "um_hoodedtree", anim = "idle_moss_full", workable = "AXE", deps = { "frog", "twigs", "log", "feather_robin", "feather_robin_winter", "feather_canary", "feather_crow", "spider", "aphid", "um_moss" }, specialinfo = "GIANT_TREE", use_bg = true },
    um_moss = { name = "um_moss", tex = "um_moss.tex", type = "food", prefab = "um_moss", stacksize = 20, hungervalue = TUNING.CALORIES_SMALL / 2, healthvalue = TUNING.HEALING_SMALL, sanityvalue = TUNING.SANITY_SUPERTINY, foodtype = FOODTYPE.UM_HORRIBLE_VEGGIE, build = "um_moss", bank = "um_moss", anim = "idle", fueltype = "BURNABLE", fuelvalue = TUNING.SMALL_FUEL, burnable = true },

    um_bear_trap_equippable_gold = { name = "um_bear_trap_equippable_gold", tex = "um_bear_trap_equippable_gold.tex", type = "item", prefab = "um_bear_trap_equippable_gold", weapondamage = 60, finiteuses = 8, health = TUNING.WALRUS_HEALTH / 1.5, bank = "um_bear_trap", build = "um_bear_trap_gold", anim = "idle", deps = { "goldnugget", "houndstooth", "snappy_jaw", "researchlab2" }, animoffsetx = -50 },
    um_bear_trap_equippable_tooth = { name = "um_bear_trap_equippable_tooth", tex = "um_bear_trap_equippable_tooth.tex", type = "item", prefab = "um_bear_trap_equippable_tooth", weapondamage = 60, finiteuses = 1, health = TUNING.WALRUS_HEALTH / 1.5, bank = "um_bear_trap", build = "um_bear_trap_tooth", anim = "idle", deps = { "rocks", "snappy_jaw", "researchlab" }, animoffsetx = -50 },
    um_bear_trap_old = { name = "um_bear_trap_old", tex = "um_bear_trap_old.tex", type = "thing", prefab = "um_bear_trap_old", damage = 60, health = TUNING.WALRUS_HEALTH, bank = "um_bear_trap", build = "um_bear_trap_old", anim = "idle", deps = { "walrus_camp", "hooded_fern", "snappy_jaw" }, animoffsetx = -50, use_bg = true },
    um_bear_trap = { name = "um_bear_trap", tex = "um_bear_trap.tex", type = "thing", prefab = "um_bear_trap", damage = 60, health = TUNING.WALRUS_HEALTH, bank = "um_bear_trap", build = "um_bear_trap", anim = "idle", deps = { "walrus", "snappy_jaw" }, animoffsetx = -50, use_bg = true },
    snappy_jaw = { name = "snappy_jaw", tex = "snappy_jaw.tex", type = "item", prefab = "snappy_jaw", stacksize = 10, bank = "um_bear_trap", build = "um_bear_trap_old", anim = "item", deps = { "flint", "rope", "houndstooth" } },
    jawed_scythe = { name = "jawed_scythe", tex = "jawed_scythe.tex", subcat = "tool", type = "item", prefab = "jawed_scythe", weapondamage = TUNING.SPEAR_DAMAGE * 1.3, finiteuses = 100, toolactions = { "SCYTHE" }, build = "scythe_jawed", bank = "scythe_voidcloth", anim = "idle", deps = { "twigs", "steelwool", "snappy_jaw", "researchlab2" } },
    um_boomberry_bomb = { name = "um_boomberry_bomb", tex = "um_boomberry_bomb.tex", subcat = "weapon", type = "item", prefab = "um_boomberry_bomb", stacksize = 20, weapondamage = TUNING.DSTU.BOOMBERRYBOMB_DAMAGE, weaponrange = 10, build = "um_boomberry_bomb", bank = "um_boomberry_bomb", anim = "idle", deps = { "giant_blueberry", "cutgrass", "twigs", "researchlab" } },
    aphid = { name = "aphid", tex = "aphid.tex", subcat = "insect", type = "creature", prefab = "aphid", health = 100, damage = 10, build = "aphid", bank = "weevole", anim = "idle", perishable = TUNING.BUTTERFLY_PERISH_TIME, deps = { "monstermeat", "steelwool", "hooded_fern" }, use_bg = true },
    woodpecker = { name = "woodpecker", tex = "woodpecker.tex", subcat = "bird", type = "creature", prefab = "woodpecker", health = 25, build = "woodpecker_build", bank = "crow", anim = "idle", perishable = 2400, deps = { "cookedsmallmeat", "cutgrass", "feather_crow", "feather_robin", "flint", "seeds", "smallmeat", "twigs" }, use_bg = true },
    um_hat_leafwing = { name = "um_hat_leafwing", tex = "um_hat_leafwing.tex", subcat = "hat", type = "item", prefab = "um_hat_leafwing", build = "um_hat_leafwing", scale = 0.5, animoffsetx = -45, animoffsety = -10, bank = "catcoonhat", anim = "anim", perishable = 4800, waterproofer = TUNING.WATERPROOFNESS_SMALL, snowmandecor = true, deps = { "um_moss", "log", "um_leafwing", "spoiled_food", "researchlab2", } },
    um_leafwing = { name = "um_leafwing", tex = "um_leafwing.tex", type = "item", prefab = "um_leafwing", build = "um_leafwing", bank = "um_leafwing", anim = "idle", fueltype = "BURNABLE", fuelvalue = TUNING.LARGE_FUEL, perishable = TUNING.PERISH_FAST, stackable = TUNING.STACK_SIZE_SMALLITEM, foodtype = "MEAT", hungervalue = TUNING.CALORIES_TINY, healthvalue = TUNING.HEALING_SMALL, sanityvalue = -TUNING.SANITY_TINY },

    hooded_fern = { name = "hooded_fern", tex = "hooded_fern.tex", type = "thing", prefab = "hooded_fern", build = "um_thicket", bank = "um_thicket", anim = "idle", pickable = true, burnable = true, deps = { "um_hat_leafwing", "armor_bramble", --[["um_armor_bramble_rimeweed",]] "armor_lunarplant_husk", "ash", "mound", "spider", "aphid", "seeds", "cutgrass", "twigs", "carrot_seeds", "corn_seeds", "dragonfruit_seeds", "durian_seeds", "eggplant_seeds", "pomegranate_seeds", "pumpkin_seeds", "asparagus_seeds", "tomato_seeds", "potato_seeds", "onion_seeds", "pepper_seeds", "garlic_seeds", "watermelon_seeds" }, use_bg = true },

    um_fern_fox = { name = "um_fern_fox", tex = "um_fern_fox.tex", type = "creature", prefab = "um_fern_fox", health = 150, build = "fern_fox", bank = "fern_fox", anim = "idle_loop", deps = { "plantmeat", "um_moss", "um_fern_fox_den" }, use_bg = true },
    um_fern_fox_den = { name = "um_fern_fox_den", tex = "um_fern_fox_den.tex", type = "thing", prefab = "um_fern_fox_den", build = "um_fox_den", bank = "um_fox_den", anim = "idle", workable = "DIG", burnable = true, deps = { "rocks", "um_moss", "twigs" }, use_bg = true },
    giant_tree_birdnest = { name = "giant_tree_birdnest", tex = "giant_tree_birdnest.tex", type = "thing", prefab = "giant_tree_birdnest", build = "giant_tree_nest", bank = "giant_tree_nest", anim = "idle_3", burnable = true, deps = { "bird_egg", "twigs", "ash", "bird_egg_cooked", "um_giant_tree" }, use_bg = true },
    fruitbat = { name = "fruitbat", tex = "fruitbat.tex", type = "creature", prefab = "fruitbat", health = 100, damage = "20-" .. TUNING.STARFISH_TRAP_DAMAGE, build = "fruitbat", bank = "fruitbat", anim = "idle", deps = { "um_leafwing", "giant_blueberry", "blueberryplant" }, animoffsetx = -20, use_bg = true },

    pitcherplant = { name = "pitcherplant", tex = "pitcherplant.tex", type = "thing", prefab = "pitcherplant", build = "pitcher", bank = "pitcher", anim = "swing", deps = { "honey", "fruitbat" }, animoffsety = -70, animoffsetx = 20, use_bg = true },

    --broiling
    springrock1 = { name = "springrock1", tex = "springrock1.tex", type = "thing", prefab = "springrock1", build = "springrock1", bank = "springrock1", anim = "full", workable = "MINE", deps = { "nitre", "rocks" }, use_bg = true },
    springrock2 = { name = "springrock2", tex = "springrock2.tex", type = "thing", prefab = "springrock2", build = "springrock2", bank = "springrock2", anim = "full", workable = "MINE", deps = { "flint", "nitre", "rocks" }, use_bg = true },
    springrock3 = { name = "springrock3", tex = "springrock3.tex", type = "thing", prefab = "springrock3", build = "springrock3", bank = "springrock3", anim = "full", workable = "MINE", deps = { "flint", "goldnugget", "nitre", "rocks" }, use_bg = true },
    cave_entrance_magmabiome = { name = "cave_entrance_magmabiome", tex = "cave_entrance_magmabiome.tex", type = "POI", prefab = "cave_entrance_magmabiome", build = "cave_entrance_magmabiome", bank = "cave_entrance_magmabiome", anim = "full", workable = "MINE", deps = { "bat", "flint", "nitre", "rocks" }, use_bg = true },
    um_hotspring = { name = "um_hotspring", tex = "um_hotspring.tex", type = "thing", prefab = "um_hotspring", build = "um_hotspring", bank = "um_hotspring", anim = "big_idle", deps = { "bathbomb" }, animoffsety = 0, animoffsetx = 0, use_bg = true },

    um_spongeplant_item = { name = "um_spongeplant_item", tex = "um_spongeplant_item.tex", type = "food", prefab = "um_spongeplant_item", stacksize = 20, hungervalue = 18.8, healthvalue = 3, sanityvalue = -10, foodtype = "VEGGIE", build = "um_spongeplant", bank = "um_spongeplant_item", anim = "idle", perishable = TUNING.PERISH_FAST, deps = { "spoiled_food", "um_spongeplant" } },
    um_spongeplant = { name = "um_spongeplant", tex = "um_spongeplant.tex", type = "thing", prefab = "um_spongeplant", build = "um_spongeplant", bank = "um_spongeplant", anim = "idle", burnable = true, workable = "MINE", deps = { "um_spongeplant_item", "marble" }, use_bg = true },

    snapalm = { name = "snapalm", tex = "snapalm.tex", type = "item", prefab = "snapalm", stacksize = 40, build = "snapalm", bank = "snapalm", anim = "idle", burnable = true },
    snaildrakehat = { name = "snaildrakehat", tex = "snaildrakehat.tex", subcat = "armor", type = "item", prefab = "snaildrakehat", armor = TUNING.ARMOR_SLURTLEHAT, absorb_percent = 0.7, build = "snaildrakehat", bank = "snaildrakehat", anim = "anim", waterproofer = TUNING.WATERPROOFNESS_SMALL, snowmandecor = true, deps = { "snaildrake_magma", "slurtle_shellpieces" } },
    snaildrakebucket = { name = "snaildrakebucket", tex = "snaildrakebucket_empty.tex", type = "item", prefab = "snaildrakebucket", build = "snaildrakebucket", bank = "snaildrakebucket", anim = "empty", deps = { "snaildrake_slime", "slurtle_shellpieces", "pond", "pond_cave", "oasislake", "lava_pond" } },
    snaildrake_hole = { name = "snaildrake_hole", tex = "snaildrake_hole.tex", type = "thing", prefab = "snaildrake_hole", build = "snaildrake_hole", bank = "snaildrake_hole", anim = "idle", deps = { "snaildrake_slime", "snaildrake_magma" }, use_bg = true },
    snaildrake_slime = { name = "snaildrake_slime", tex = "snaildrake_slime.tex", type = "creature", prefab = "snaildrake_slime", health = 450, damage = 25, build = "snaildrake_holeshell", bank = "snaildrake_holeshell", anim = "idle", deps = { "slurtle_shellpieces", "snaildrakebucket", "snapalm" }, scale = 2, animoffsetx = -10, animoffsety = -20, use_bg = true },
    snaildrake_magma = { name = "snaildrake_magma", tex = "snaildrake_magma.tex", type = "creature", prefab = "snaildrake_magma", health = 450, damage = 25, build = "snaildrake_spikeshell", bank = "snaildrake_spikeshell", anim = "idle", deps = { "slurtle_shellpieces", "snaildrakebucket", "snapalm" }, scale = 2, animoffsetx = -10, animoffsety = -20, use_bg = true },

    boulder_crab = { name = "boulder_crab", tex = "boulder_crab.tex", type = "creature", prefab = "boulder_crab", health = 500, damage = 34, build = "boulder_crab", bank = "boulder_crab", anim = "idle", animoffsetx = 15, deps = { "rock1", "rock2", "rock_moon", "rock_flintless", "springrock1", "springrock2", "springrock3", "meat", "rocks" }, scale = 1.5, use_bg = true },

    --misc.
    trapdoor = { name = "trapdoor", tex = "trapdoor.tex", type = "thing", prefab = "trapdoor", build = "trapdoor", bank = "trapdoor", anim = "idle", workable = "MINE", deps = { "rocks", "spider_trapdoor" }, use_bg = true },
    spider_trapdoor = { name = "spider_trapdoor", tex = "spider_trapdoor.tex", subcat = "spider", type = "creature", prefab = "spider_trapdoor", sanityaura = -0.66666666666667, health = 400, damage = 34, build = "spider_trapdoor", bank = "spider", anim = "idle", perishable = 2400, deps = { "monstermeat", "spidergland", "trapdoor", "trapdoorgrass" }, use_bg = true },
    mutator_trapdoor = { name = "mutator_trapdoor", tex = "mutator_trapdoor.tex", subcat = "mutator", type = "food", prefab = "mutator_trapdoor", stacksize = 20, hungervalue = 12.5, healthvalue = -3, sanityvalue = -10, foodtype = "MEAT", build = "um_spider_mutators", bank = "um_spider_mutators", anim = "trapdoor", fueltype = "BURNABLE", fuelvalue = 15, burnable = true, craftingprefab = "webber", deps = { "cutgrass", "monstermeat", "spidergland", "spider_trapdoor" } },
    trapdoorgrass = { name = "trapdoorgrass", tex = "trapdoorgrass.tex", type = "thing", prefab = "trapdoorgrass", build = "trapdoorgrass", bank = "trapdoorgrass", anim = "idle", workable = "DIG", pickable = true, burnable = true, deps = { "cutgrass", "dug_grass", "trapdoor" }, use_bg = true, animoffsety = -20 },

    monstersmallmeat = { name = "monstersmallmeat", tex = "monstersmallmeat.tex", type = "food", prefab = "monstersmallmeat", stacksize = 40, hungervalue = TUNING.CALORIES_TINY, healthvalue = -15, sanityvalue = -10, foodtype = "MEAT", build = "extra_monsterfoods", bank = "extra_monsterfoods", anim = "idle", perishable = TUNING.PERISH_FAST, deps = { "spoiled_food", "meatrack", "meatrack_hermit", "meatrack_hermit_multi" } },
    cookedmonstersmallmeat = { name = "cookedmonstersmallmeat", tex = "cookedmonstersmallmeat.tex", type = "food", prefab = "cookedmonstersmallmeat", stacksize = 40, hungervalue = TUNING.CALORIES_TINY, healthvalue = -5, sanityvalue = -10, foodtype = "MEAT", build = "extra_monsterfoods", bank = "extra_monsterfoods", anim = "cooked", perishable = TUNING.PERISH_SLOW, deps = { "spoiled_food", "monstersmallmeat" } },
    monstersmallmeat_dried = { name = "monstersmallmeat_dried", tex = "monstersmallmeat_dried.tex", type = "food", prefab = "monstersmallmeat_dried", stacksize = 40, hungervalue = TUNING.CALORIES_TINY, healthvalue = -5, sanityvalue = -10, foodtype = "MEAT", build = "extra_monsterfoods", bank = "extra_monsterfoods", anim = "dried", perishable = TUNING.PERISH_PRESERVED, deps = { "spoiled_food", "meatrack", "meatrack_hermit", "meatrack_hermit_multi", "monstersmallmeat" } },

    um_monsteregg = { name = "um_monsteregg", tex = "um_monsteregg.tex", type = "food", prefab = "um_monsteregg", stacksize = 40, hungervalue = 9.375, healthvalue = -15, sanityvalue = -10, foodtype = "MEAT", build = "extra_monsterfoods", bank = "extra_monsterfoods", anim = "egg", perishable = 4800, deps = { "um_monsteregg_cooked", "rottenegg", "birdcage" } },
    um_monsteregg_cooked = { name = "um_monsteregg_cooked", tex = "um_monsteregg_cooked.tex", type = "food", prefab = "um_monsteregg_cooked", stacksize = 40, hungervalue = 9.375, healthvalue = -5, sanityvalue = -10, foodtype = "MEAT", build = "extra_monsterfoods", bank = "extra_monsterfoods", anim = "egg_cooked", perishable = 2880, deps = { "spoiled_food" } },

    --um winter
    um_blowdart_rime = CreateBasicEntry("um_blowdart_rime", "item", "idle_rime", { stacksize = 40, weapondamage = 75, weaponrange = 8, deps = { "um_rimeweed_itemvine", "cutreeds", "feather_robin_winter", "researchlab2" } }),

    rimeweed_barrier = { name = "rimeweed_barrier", tex = "rimeweed_barrier.tex", type = "creature", prefab = "rimeweed_barrier", damage = 20, health = 200, build = "rimeweed", bank = "rimeweed", anim = "barrier_idle", deps = { "rimeweed_main" }, use_bg = true },
    rimeweed_main = { name = "rimeweed_main", tex = "rimeweed_main.tex", type = "creature", prefab = "rimeweed_main", health = 600, build = "rimeweed", bank = "rimeweed", anim = "core_large", deps = { "rimeweed_barrier", "um_rimeweed_itemvine" }, use_bg = true },
    snowmong = { name = "snowmong", tex = "snowmong.tex", type = "creature", prefab = "snowmong", damage = 20, health = 200, build = "snowmong", bank = "snowmong", anim = "idle", deps = { "snowball_item", "um_ice_tail", "charcoal", "ice", }, use_bg = true },
    snowpile = { name = "snowpile", tex = "snowpile.tex", type = "thing", prefab = "snowpile", build = "snow_dune", bank = "snow_dune", anim = "full", workable = "DIG", deps = { "snowmong", "snowball_item" }, use_bg = true },
    glacialhound = { name = "glacialhound", tex = "glacialhound.tex", subcat = "hound", type = "creature", prefab = "glacialhound", sanityaura = -0.66666666666667, health = TUNING.WARGLET_HEALTH * 1.25, damage = TUNING.HOUND_DAMAGE * 2, build = "um_ice_warg", bank = "um_ice_warg", anim = "idle", deps = { "houndstooth", "monstermeat", "ice", "bluegem", "torch", "blowdart_fire", "firestaff", "lighter", "um_gemologyredgem2" }, use_bg = true },

    um_hat_rime = { name = "um_hat_rime", tex = "um_hat_rime.tex", subcat = "armor", type = "item", prefab = "um_hat_rime", armor = "INDESTRUCTIBLE", absorb_percent = "40-75", build = "um_hat_rime", animoffsetx = -20, bank = "catcoonhat", perishable = 3.5 * TUNING.PERISH_TWO_DAY, anim = "anim", waterproofer = 0.2, snowmandecor = true, deps = { "um_ice_tail", "um_rimeweed_itemvine", "rocks", "researchlab2" } },
    um_ice_tail = { name = "um_ice_tail", tex = "um_ice_tail.tex", type = "item", prefab = "um_ice_tail", build = "um_ice_tail", bank = "um_ice_tail", perishable = TUNING.PERISH_FAST, anim = "idle", deps = {} },
    um_ice_sicle = { name = "um_ice_sicle", tex = "um_ice_sicle.tex", subcat = "tool", type = "item", prefab = "um_ice_sicle", weapondamage = TUNING.SPEAR_DAMAGE * 1.3, finiteuses = 200, toolactions = { "SCYTHE" }, build = "um_ice_sicle", bank = "scythe_voidcloth", anim = "idle", deps = { "icestaff", "livinglog", "um_rimeweed_itemflower" } },
    saltpack = { name = "saltpack", tex = "saltpack.tex", subcat = "tool", type = "item", prefab = "saltpack", build = "saltpack", bank = "umbrella", anim = "idle", fueledmax = TUNING.TORCH_FUEL * 2, fueledrate = TUNING.TORCH_FUEL * 2 / 100, fueledtype1 = "SALT", fueleduses = true, deps = { "saltrock", "gears", "boards", "snowpile" } },
    snowgoggles = { name = "snowgoggles", tex = "snowgoggles.tex", subcat = "hat", type = "item", prefab = "catcoonhat", build = "hat_snowgoggles", bank = "catcoonhat", anim = "anim", insulator = 120, insulator_type = "winter", dapperness = TUNING.DAPPERNESS_MED, fueledmax = TUNING.CATCOONHAT_PERISHTIME, fueledrate = 1, fueledtype1 = "USAGE", sewable = true, snowmandecor = true, deps = { "goggleshat", "beefalowool", "catcoonhat", "researchlab3" } },
    um_armor_bramble_rimeweed = { name = "um_armor_bramble_rimeweed", tex = "um_armor_bramble_rimeweed.tex", subcat = "armor", type = "item", prefab = "um_armor_bramble_rimeweed", damage = 20, armor = 525, absorb_percent = 0.8, build = "um_armor_bramble_rimeweed", bank = "um_armor_bramble_rimeweed", anim = "idle", fueltype = "BURNABLE", fuelvalue = 180, burnable = true, craftingprefab = "wormwood", deps = { "um_rimeweed_itemflower", "um_rimeweed_itemvine", "armor_bramble" } },
    um_rimeweed_itemvine = { name = "um_rimeweed_itemvine", tex = "um_rimeweed_itemvine.tex", type = "item", prefab = "um_rimeweed_itemvine", stacksize = 40, build = "um_rimeweed_itemvine", bank = "um_rimeweed_itemvine", anim = "idle", perishable = 4 * TUNING.PERISH_TWO_DAY, deps = { "twigs", "rimeweed_barrier" } },
    um_rimeweed_itemflower = { name = "um_rimeweed_itemflower", tex = "um_rimeweed_itemflower.tex", type = "item", prefab = "um_rimeweed_itemflower", hungervalue = 25, foodtype = "VEGGIE", stacksize = 40, build = "um_rimeweed_itemflower", bank = "um_rimeweed_itemflower", anim = "idle", perishable = 3 * TUNING.PERISH_TWO_DAY, deps = { "spoiled_food", "rimeweed_main" } },
    um_rimeweed_icepack = { name = "um_rimeweed_icepack", tex = "um_rimeweed_icepack.tex", type = "item", prefab = "um_rimeweed_icepack", stacksize = 40, build = "um_rimeweed_icepack", bank = "um_rimeweed_icepack", anim = "idle", perishable = 10 * TUNING.PERISH_TWO_DAY, deps = { "papyrus", "ice", "researchlab2", "um_rimeweed_itemvine" } },
    rimeweed_whip = { name = "rimeweed_whip", tex = "rimeweed_whip.tex", subcat = "weapon", type = "item", prefab = "rimeweed_whip", weapondamage = 51, weaponrange = 2, finiteuses = 150, build = "um_rimelash", bank = "whip", anim = "idle", deps = { "rimeweed_main", "um_rimeweed_itemvine" } },

    --magma caves
    gloomcap = { name = "gloomcap", prefab = "gloomcap", tex = "gloomcap.tex",type = "food", anim = "idle", bank = "gloomcap_item", build = "gloomcap_item", foodtype = "VEGGIE", hungervalue = 18.8, healthvalue = -20, sanityvalue = -33, burnable = true, perishable = 3 * TUNING.PERISH_TWO_DAY, stacksize = 40, deps = { "mushtree_shadow", "spoiled_food", "gloomcap_cooked" } },
    gloomcap_cooked = { name = "gloomcap_cooked", prefab = "gloomcap_cooked", type = "food", tex = "gloomcap_cooked.tex", anim = "cooked", bank = "gloomcap_item", build = "gloomcap_item", foodtype = "VEGGIE", hungervalue = 18.8, healthvalue = -3, sanityvalue = -10, burnable = true, perishable = 3 * TUNING.PERISH_TWO_DAY, stacksize = 40, deps = { "mushtree_shadow", "spoiled_food" } },

    mushtree_shadow = { name = "mushtree_shadow", tex = "mushtree_shadow.tex", type = "thing", prefab = "mushtree_shadow", build = "gloomcap", bank = "gloomcap", anim = "idle_loop", sanityaura = -TUNING.SANITYAURA_MED, workable = "AXE", deps = { "log", "gloomcap" }, use_bg = true },
    um_fyrite = CreateBasicEntry("um_fyrite", "item", nil, { stacksize = 40, weapondamage = 50, deps = { "fyriterock", "um_pyrite_ceiling" } }),
    um_ghost_pepper_item = CreateBasicEntry("um_ghost_pepper_item", "item", nil, { stacksize = 40, foodtype = "VEGGIE", perishable = TUNING.PERISH_FAST / 6, healthvalue = -3, hungervalue = 12.5, sanityvalue = -10, deps = { "pepper", "um_ghost_pepper" } }),
    viperfruit_lesser = CreateBasicEntry("viperfruit_lesser", "item", nil, { stacksize = TUNING.STACK_SIZE_LARGEITEM, foodtype = "VEGGIE", perishable = TUNING.PERISH_MED, healthvalue = TUNING.HEALING_SMALL, fueltype = "WORMLIGHT", fuelvalue = TUNING.MED_FUEL, hungervalue = TUNING.CALORIES_MEDSMALL, sanityvalue = -TUNING.SANITY_MED, deps = {} }),
    viperfruit = CreateBasicEntry("viperfruit", "item", nil, { stacksize = TUNING.STACK_SIZE_LARGEITEM, foodtype = "VEGGIE", perishable = TUNING.PERISH_MED, healthvalue = TUNING.HEALING_MOREMEDSMALL, fueltype = "WORMLIGHT", fuelvalue = TUNING.LARGE_FUEL * 1.33, hungervalue = TUNING.CALORIES_LARGE, sanityvalue = -TUNING.SANITY_LARGE, deps = {} }),
    um_flamethrower = { bank = "um_flameburster", tex = "um_flamethrower.tex", name = "um_flamethrower", prefab = "um_flamethrower", build = "um_flameburster", anim = "idle", type = "item",  finiteuses = 400, deps = { "pepper", "um_ghost_fajita", "spice_chili", "firenettles", "firenettles_dried", "um_rimeweed_itemflower", "um_ghost_pepper_item", "um_fyrite", "rocks", "um_pepperdragon_bladder"  } },
    um_hat_pepperdragon = { name = "um_hat_pepperdragon", tex = "um_hat_pepperdragon.tex", subcat = "hat", type = "item", prefab = "um_hat_pepperdragon", build = "um_hat_pepperdragon", bank = "catcoonhat", anim = "anim", insulator_type = "winter", fueledmax = TUNING.STRAWHAT_PERISHTIME, fueledrate = 1, fueledtype1 = "USAGE", sewable = true, snowmandecor = true, deps = { "um_pepperdragon_bladder", "um_fyrite", "redgem", "researchlab3" } },
    um_fyre_bomb = CreateBasicEntry("um_fyre_bomb", "item", nil, { subcat = "weapon", stacksize = 20, weapondamage = TUNING.DSTU.PYREBOMB_DAMAGE, weaponrange = 10, deps = { "twigs", "rocks", "um_fyrite", "researchlab2" } }),
    um_armor_pyre_nettles = CreateBasicEntry("um_armor_pyre_nettles", "item", "anim", { subcat = "armor", armor = 1000, perishable = TUNING.TOTAL_DAY_TIME * 5, absorb_percent = TUNING.ARMORGRASS_ABSORPTION, burnable = true, deps = { "um_smolder_spore", "firenettles", "silk" } }),
    um_pepperdragon_bladder = CreateBasicEntry("um_pepperdragon_bladder", "item", nil, { stacksize = TUNING.STACK_SIZE_MEDITEM, deps = { "um_pepperdragon" } }),
    um_firecream = CreateBasicEntry("um_firecream", "item", nil, { stacksize = 40, deps = { "um_pepperdragon_bladder", "um_ghost_pepper_item", "firenettles_dried", "researchlab2" } }),
    um_blowdart_pyre = CreateBasicEntry("um_blowdart_pyre", "item", "idle_pyre", { stacksize = 40, weapondamage = 25, weaponrange = 8, deps = { "um_smolder_spore", "firenettles", "cutreeds", "researchlab2" } }),
    um_smolder_spore = CreateBasicEntry("um_smolder_spore", "item", nil, { stacksize = 20, workable = "NET", deps = { "um_pyre_nettles" }, perishable = TUNING.TOTAL_DAY_TIME, fueltype = "BURNABLE", fuelvalue = TUNING.LARGE_FUEL, healthvalue = -10, hungervalue = 0, sanityvalue = 0, foodtype = "GOODIES" }),
    um_pyre_nettles = { name = "um_pyre_nettles", tex = "um_pyre_nettles.tex", prefab = "um_pyre_nettles", type = "thing", damage = 20, pickable = true, build = "um_pyre_nettles", bank = "um_pyre_nettles", anim = "pn5_idle", deps = { "firenettles" }, use_bg = true },
    magmarock1 = { name = "magmarock1", tex = "magmarock1.tex", type = "thing", prefab = "magmarock1", build = "magmarock1", bank = "magmarock1", anim = "full", workable = "MINE", deps = { "goldnugget", "flint", "fossil_piece", "redgem", "rocks" }, use_bg = true },
    magmabone = { name = "magmabone", tex = "magmabone.tex", type = "thing", prefab = "magmabone", build = "magmabone", bank = "magmabone", anim = "piece1", workable = "HAMMER", deps = { "houndstooth", "boneshard", "fossil_piece" }, use_bg = true },
    um_pyrite_ceiling = CreateBasicEntry("um_pyrite_ceiling", "thing", "idle_full", { deps = { "um_fyrite" } }),
    um_ribopod = CreateBasicEntry("um_ribopod", "creature", nil, { health = 500, damage = 10, deps = { "fishmeat_small", "boneshard", "um_ribopodden" } }),
    um_ribopodden = CreateBasicEntry("um_ribopodden", "thing", nil, { workable = "HAMMER", deps = { "boneshard", "rocks", "researchlab3" } }),
    um_ghost_pepper = CreateBasicEntry("um_ghost_pepper", "thing", "idle_fruit", { pickable = true }),
    fyriterock = CreateBasicEntry("fyriterock", "thing", "full", { workable = "MINE", damage = 50, deps = { "rocks", "flint", "redgem", "fossil_piece", "um_fyrite" } }),
    viperfruit_plant = { name = "viperfruit_plant", tex = "viperfruit_plant.tex", type = "thing", prefab = "viperfruit_plant", build = "viperworm", bank = "worm", anim = "berry_idle", use_bg = true, pickable = true, deps = { "viperling", "viperfruit_lesser" } },
    viperworm = { name = "viperworm", tex = "viperworm.tex", type = "creature", prefab = "viperworm", speechstatus = "WORM", sanityaura = -0.41666666666667, health = 900, damage = 75, animpercent = 0.37, build = "viperworm", bank = "worm", anim = "atk", pickable = true, deps = { "monstermeat", "viperfruit", "viperling" }, notes = { shadow_aligned = true }, use_bg = true },
    viperling = { name = "viperling", tex = "viperling.tex", type = "creature", prefab = "viperling", sanityaura = -0.41666666666667, health = 100, damage = 37.5, multcolour = { "0", "0", "0" }, animpercent = 0.37, build = "viperworm", bank = "worm", anim = "atk", notes = { shadow_aligned = true }, use_bg = true },
    ruins_statue_miner = { name = "ancient_statue", tex = "ruins_statue_miner.tex", subcat = "structure", type = "thing", prefab = "ruins_statue_miner", speechname = "ancient_statue", build = "minerstatue", bank = "minerstatue", anim = "idle_full", workable = "MINE", deps = { "nightmarefuel", "thulecite", }, use_bg = true },
    um_pepperdragon_nest = CreateBasicEntry("um_pepperdragon_nest", "thing", nil, { workable = "HAMMER", deps = { "um_pepperdragon", "firenettles", "boneshard" } }),
    um_pepperdragon = CreateBasicEntry("um_pepperdragon", "giant", "idle1", { health = 2000, damage = 75, deps = { "meat", "um_pepperdragon_bladder", "mitegland" } }),

    --swamp things
    marsh_grass = CreateBasicEntry("marsh_grass", "thing", "idle_loop", { burnable = true, build = "bush_marsh", bank = "bank_a26ad8bb", animoffsetx = -25 }),
    riceplant = CreateBasicEntry("riceplant", "thing", "idle", { deps = { "rice" }, name = "riceplant1", burnable = true, animoffsetx = -50, animoffsety = 50, pickable = true }),
    rice = CreateBasicEntry("rice", "food", nil, { burnable = true, name = "rice1", deps = { "rice_cooked" }, foodtype = "UM_HORRIBLE_VEGGIE", hungervalue = 12.5, stacksize = TUNING.STACK_SIZE_SMALLITEM }),
    rice_cooked = CreateBasicEntry("rice_cooked", "food", "cooked", { bank = "rice", build = "rice", burnable = true, name = "rice_cooked1", deps = { "spoiled_food" }, foodtype = "VEGGIE", healthvalue = -1, hungervalue = 12.5, sanityvalue = 0, perishable = TUNING.PERISH_SUPERFAST, stacksize = TUNING.STACK_SIZE_SMALLITEM })
}

return data

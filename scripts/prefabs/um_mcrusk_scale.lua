local assets =
{
    Asset("ANIM", "anim/macrusk_scale.zip"),
}

local guaranteed_loots = {
    red = {
        {prefab = "blowdart_pipe", num = 2},
        {prefab = "snappy_jaw", num = 3},
        {prefab = "gunpowder", num = 5},
    },
    blue = {
        {prefab = "sludge"},
        {prefab = "saltrock", num = 5},
        {prefab = "gnarwail_horn"},
    },
    purple = {
        {prefab = "nightmarefuel", num = 3},
        {prefab = "livinglog", num = 3},
        {prefab = "thulecite_pieces", num = 20},
    },
    yellow = {
        {prefab = "lightninggoathorn"},
        {prefab = "gears", num = 5},
        {prefab = "walrus_tusk", num = 2},
    },
    green = {
        {prefab = "thulecitebugnet", finiteuses = 0.1},
        {prefab = "nutrientsgoggleshat"},
        {prefab = "multitool_axe_pickaxe"},
    },
    orange = {
        {prefab = "rope", num = 5},
        {prefab = "cutstone", num = 10},
        {prefab = "boards", num = 10},
    },
    pale = {
        {prefab = "redgem"}, 
        {prefab = "yellowgem"},
        {prefab = "opalpreciousgem"},
    },
}

local random_loots = {
    red = {
        {
            {prefab = "axe", finiteuses = 0.2, enchant = {name = "um_gemologyredgem1",tier = 1}},
            {prefab = "axe", finiteuses = 0.5, enchant = {name = "um_gemologyredgem2",tier = 1}},
            {prefab = "spear"},
            {prefab = "tentaclespike"},
            {prefab = "jawed_scythe"},
            {prefab = "blowdart_pipe", nummin = 1, nummax = 3},
            {prefab = "blowdart_yellow", nummin = 1, nummax = 3},
            {prefab = "blowdart_fire", nummin = 3, nummax = 6},
            {prefab = "blowdart_sleep", nummin = 3, nummax = 6},
            {prefab = "um_boomberry_bomb", nummin = 1, nummax = 3},
            {prefab = "um_bear_trap_equippable_tooth", nummin = 1, nummax = 3},
        },
        {
            {prefab = "spear", finiteuses = 0.5, enchant = {name = "um_gemologyredgem1",tier = 1}},
            {prefab = "spear", enchant = {name = "um_gemologyredgem2",tier = 1}},
            {prefab = "tentaclespike", enchant = {name = "um_gemologyredgem2",tier = 1}},
            {prefab = "jawed_scythe", enchant = {name = "um_gemologyredgem2",tier = 1}},
            {prefab = "beakbasher", finiteuses = 0.5, enchant = {name = "um_gemologyredgem2",tier = 1}},
            {prefab = "um_blowdart_pyre", nummin = 2, nummax = 5},
            {prefab = "um_fyre_bomb", nummin = 3, nummax = 6},
            {prefab = "rat_whip"},
            {prefab = "bugzapper"},
            {prefab = "um_bear_trap_equippable_gold"},
            {prefab = "blowdart_pipe", nummin = 3, nummax = 10},
            {prefab = "blowdart_yellow", nummin = 3, nummax = 10},
            {prefab = "blowdart_fire", nummin = 6, nummax = 10},
            {prefab = "blowdart_sleep", nummin = 6, nummax = 10},
            {prefab = "gunpowder", nummin = 6, nummax = 10},
        },
        {
            {prefab = "um_blowdart_pyre", nummin = 10, nummax = 20},
            {prefab = "tentaclespike", enchant = {name = "um_gemologyredgem1",tier = 2}},
            {prefab = "jawed_scythe", enchant = {name = "um_gemologyredgem2",tier = 2}},
            {prefab = "tentaclespike", enchant = {name = "um_gemologyredgem2",tier = 2}},
            {prefab = "beakbasher", finiteuses = 0.5, enchant = {name = "um_gemologyredgem2",tier = 2}},
            {prefab = "tentaclespike", finiteuses = 0.5, enchant = {name = "um_gemologyredgem2",tier = 3}},
            {prefab = "um_flamethrower", finiteuses = 0.5},

        },
    },
    blue = {
        {
            {prefab = "driftwood_log"},
            {prefab = "driftwood_log", num = 2},
            {prefab = "driftwood_log", num = 3},
            {prefab = "kelp"}, -- Multiple instances to try to take weight away from lures alone
            {prefab = "kelp", num = 2},
            {prefab = "kelp", num = 3},
            {prefab = "boat_item"},
            {prefab = "boat_item"},
            {prefab = "boat_item"},
            {prefab = "boatpatch"},
            {prefab = "boatpatch", nummin = 2, nummax = 5},
            {prefab = "oceanfishinglure_spinner_red", nummin = 2, nummax = 5},
            {prefab = "oceanfishinglure_spinner_green", nummin = 2, nummax = 5},
            {prefab = "oceanfishinglure_spinner_blue", nummin = 2, nummax = 5},
            {prefab = "oceanfishinglure_spoon_red", nummin = 2, nummax = 5},
            {prefab = "oceanfishinglure_spoon_green", nummin = 2, nummax = 5},
            {prefab = "oceanfishinglure_spoon_blue", nummin = 2, nummax = 5},
            {prefab = "flotationcushion"},
            {prefab = "flotationcushion"},
            {prefab = "flotationcushion"},
            {prefab = "oceanfishingbobber_ball", nummin = 2, nummax = 5},
            {prefab = "oceanfishingbobber_oval", nummin = 2, nummax = 5},
            {prefab = "oceanfishingbobber_crow", nummin = 2, nummax = 5},
            {prefab = "oceanfishingbobber_robin", nummin = 2, nummax = 5},
            {prefab = "oceanfishingbobber_robin_winter", nummin = 2, nummax = 5},
            {prefab = "oceanfishingbobber_canary", nummin = 2, nummax = 5},
            {prefab = "saltrock", nummin = 3, nummax = 6},
        },
        {
            {prefab = "moonglassaxe"},
            {prefab = "glasscutter"},
            {prefab = "kelp", num = 3},
            {prefab = "moonrocknugget", nummin = 6, nummax = 10},
            {prefab = "driftwood_log", nummin = 6, nummax = 10},
            {prefab = "sea_sludge", nummin = 3, nummax = 6},
            {prefab = "saltrock", nummin = 5, nummax = 10},
            {prefab = "oceanfishingbobber_goose", nummin = 5, nummax = 10},
            {prefab = "oceanfishingbobber_malbatross", nummin = 5, nummax = 10},
        },
        {
            {prefab = "moonglassaxe", enchant = {name = "um_gemologybluegem1",tier = 1}},
            {prefab = "glasscutter", enchant = {name = "um_gemologybluegem1",tier = 1}},
            {prefab = "um_beemine_moon", nummin = 1, nummax = 3},
            {prefab = "um_bomb_moon", nummin = 1, nummax = 3},
            {prefab = "um_rimeweed_itemflower", nummin = 1, nummax = 3},
            {prefab = "gnarwail_horn"},
            {prefab = "rockjawleather", nummin = 2, nummax = 4},
            {prefab = "ocupus_beak", nummin = 1, nummax = 2},
            {prefab = "malbatross_feather", nummin = 10, nummax = 20},
            {prefab = "bootleg", nummin = 5, nummax = 20},
            {prefab = "trident"},
            {prefab = "boat_bumper_crabking_kit", nummin = 2, nummax = 6},
            {prefab = "um_tentaclespot_moon", nummin = 3, nummax = 5},
            {prefab = "um_boatbottle"},
        },
    },
    purple = {
        {
            {prefab = "beardhair", nummin = 1,nummax = 2},
            {prefab = "livinglog"},
            {prefab = "thulecite_pieces", num = 2},
            {prefab = "nightmarefuel",nummin = 1, nummax = 2},
            {prefab = "nightmarefuel",nummin = 1, nummax = 2},
        },
        {
            {prefab = "onemanband"},
            {prefab = "nightsword"},
            {prefab = "armor_sanity"},
            {prefab = "icestaff"},
            {prefab = "firestaff"},
            {prefab = "telestaff"},
            {prefab = "amulet"},
            {prefab = "blueamulet"},
            {prefab = "purpleamulet"},
        },
        {
            {prefab = "nightsword", enchant = {name = "um_gemologypurplegem1",tier = 1}},
            {prefab = "nightsword", enchant = {name = "um_gemologypurplegem2",tier = 1}},
            {prefab = "shadow_axe"},
            {prefab = "icestaff", enchant = {name = "um_gemologypurplegem1",tier = 1}},
            {prefab = "firestaff", enchant = {name = "um_gemologypurplegem1",tier = 1}}, -- Keep inventory is the only really useful purple enchant for these
            {prefab = "telestaff", enchant = {name = "um_gemologypurplegem1",tier = 1}},
            {prefab = "amulet"},
            {prefab = "blueamulet"},
            {prefab = "purpleamulet"},
        },
    },
    yellow = {
        {
            {prefab = "silk"},
            {prefab = "silk", nummin = 1, nummax = 2},
            {prefab = "silk", nummin = 3, nummax = 6},
            {prefab = "beefalowool"},
            {prefab = "beefalowool", nummin = 1, nummax = 2},
            {prefab = "beefalowool", nummin = 3, nummax = 6},
            {prefab = "houndstooth", nummin = 1, nummax = 2},
            {prefab = "houndstooth", nummin = 3, nummax = 5},
            {prefab = "steelwool", nummin = 1, nummax = 2},
            {prefab = "steelwool", nummin = 3, nummax = 5},
            {prefab = "feather_crow", nummin = 1, nummax = 3},
            {prefab = "feather_robin", nummin = 1, nummax = 3},
            {prefab = "feather_robin_winter", nummin = 1, nummax = 3},
            {prefab = "feather_canary", nummin = 1, nummax = 3},
        },
        {
            {prefab = "horn", nummin = 1, nummax = 2},
            {prefab = "pigskin", nummin = 4, nummax = 8},
            {prefab = "trunk_summer"},
            {prefab = "trunk_winter"},
            {prefab = "lightninggoathorn", nummin = 1, nummax = 3},
        },
        {
            {prefab = "um_peertendril", nummin = 1, nummax = 3},
            {prefab = "deerclops_eyeball"},
            {prefab = "goose_feather", nummin = 10, nummax = 20},
            {prefab = "dragon_scales"},
            {prefab = "bearger_fur"},
            {prefab = "townportaltalisman", nummin = 5, nummax = 10},
        },
    },
    green = {
        {
            {prefab = "ruins_bat", finiteuses = 0.1},
            {prefab = "multitool_axe_pickaxe", finiteuses = 0.1},
            {prefab = "nightmare_timepiece"},
            {prefab = "wall_ruins_item",nummin = 3, nummax = 10},
        },
        {
            {prefab = "ruins_bat", finiteuses = 0.5}, -- AXE I try to balance out getting a thulecite club in comparison to other weapon trades by making the durability shit
            {prefab = "multitool_axe_pickaxe", finiteuses = 0.5},
            {prefab = "yellowstaff", finiteuses = 0.1},
            {prefab = "orangestaff", finiteuses = 0.1},
            {prefab = "greenstaff", finiteuses = 0.1},
            {prefab = "ruinshat"},
            {prefab = "armorruins"},
        },
        {
            {prefab = "ruins_bat", enchant = {name = "um_gemologygreengem1",tier = 1}},
            {prefab = "ruins_bat", enchant = {name = "um_gemologygreengem2",tier = 1}},
            {prefab = "multitool_axe_pickaxe", enchant = {name = "um_gemologygreengem1",tier = 1}},
            {prefab = "multitool_axe_pickaxe", enchant = {name = "um_gemologygreengem2",tier = 1}},
            {prefab = "yellowstaff", finiteuses = 0.5},
            {prefab = "orangestaff", finiteuses = 0.5},
            {prefab = "greenstaff", finiteuses = 0.4},
            {prefab = "ruinshat"},
            {prefab = "armorruins"},
        },
    },
    orange = {
        {
          {prefab = "twigs", nummin = 5,nummax = 10},
          {prefab = "cutgrass", nummin = 5,nummax = 10},
          {prefab = "cutreeds", nummin = 5,nummax = 10},
          {prefab = "flint", nummin = 1,nummax = 5},
          {prefab = "rocks", nummin = 5,nummax = 10},
          {prefab = "goldnugget", nummin = 1,nummax = 3},
          {prefab = "log", nummin = 4,nummax = 12},
        },
        {
          {prefab = "twigs", nummin = 10,nummax = 20},
          {prefab = "cutgrass", nummin = 10,nummax = 20},
          {prefab = "rope", nummin = 5,nummax = 10},
          {prefab = "cutreeds", nummin = 10,nummax = 20},
          {prefab = "nitre", nummin = 5,nummax = 12},
          {prefab = "fireflies"},
          {prefab = "dug_grass", nummin = 1,nummax = 10},
          {prefab = "dug_sapling", nummin = 1,nummax = 10},
          {prefab = "acorn", nummin = 10,nummax = 20},
          {prefab = "pinecone", nummin = 10,nummax = 20},
          {prefab = "log", nummin = 12,nummax = 20},
        },
        {
          {prefab = "rope", num = 10},
          {prefab = "cutstone", num = 10},
          {prefab = "twigs", nummin = 20,nummax = 40},
          {prefab = "cutgrass", nummin = 20,nummax = 40},
          {prefab = "cutreeds", nummin = 20,nummax = 40},
          {prefab = "nitre", nummin = 20,nummax = 40},
          {prefab = "fireflies"},
          {prefab = "fireflies"},
          {prefab = "fireflies"}, -- AXE WOOOOOO FIREFLIES WOOOOO
          {prefab = "fireflies"},
          {prefab = "fireflies"},
          {prefab = "dug_grass", num = 10},
          {prefab = "dug_sapling", num = 10},
          {prefab = "acorn", num = 40},
          {prefab = "log", num = 20},
        },
    },
    pale = {
        {
            {prefab = ""}, -- Duplicates to make getting an additional item less likely
            {prefab = ""},
            {prefab = ""},
            {prefab = ""},
            {prefab = ""},
            {prefab = ""},
            {prefab = "bluegem"},
            {prefab = "redgem"},
            {prefab = "purplegem"}, 
            {prefab = "um_rubbleloot_pocketforge"}, -- AXE An alternative source of forges
            {prefab = "um_rubbleloot_pocketforge"}, -- AXE An alternative source of forges
            {prefab = "um_rubbleloot_pocketforge"}, -- AXE An alternative source of forges
            
        },
        {
            {prefab = "redgem", nummin = 1, nummax = 3},
            {prefab = "bluegem", nummin = 1, nummax = 3},
            {prefab = "purplegem", nummin = 1, nummax = 3},
            {prefab = "greengem"},
            {prefab = "orangegem"},
            {prefab = "yellowgem"},
            {prefab = "um_gem_repair_kit"}, -- AXE An alternative source of forges
        },
        {
            {prefab = "redgem", nummin = 3, nummax = 10},
            {prefab = "bluegem", nummin = 3, nummax = 10}, -- AXE HAR HAR HAR HAR MANY GEMS MANY GEMS
            {prefab = "purplegem", nummin = 3, nummax = 10},
            {prefab = "greengem", nummin = 1, nummax = 3},
            {prefab = "orangegem", nummin = 1, nummax = 3},
            {prefab = "yellowgem", nummin = 1, nummax = 3},
        },
    },
}

local function GetColor(name)
    name = name:gsub("um_gemology", "")
    name = name:gsub("gem%d*", "")
    -- AXE Learned what gsub does, it's a lua function that can find the first string inside of a given string and replace it with something else, 
    --in this case it allows extraction of a color from the name.
    return name
end

local function ModifyLoot(loot,loot_ref)
    if loot_ref.finiteuses and loot.components.finiteuses then
        loot.components.finiteuses:SetPercent(loot_ref.finiteuses)
    end
    if loot_ref.enchant and loot.components.gem_enchantable then
        local name = loot_ref.enchant.name
        local tier = loot_ref.enchant.tier
        loot.components.gem_enchantable:AddEnchantment(name,tier)
    end
end

local function GetLoot(gem)
    local tier = gem.tier
    local color = GetColor(gem.prefab)
    
    local loots = {}

    -- AXE Loot that is guaranteed first
    local loot_ref = guaranteed_loots[color][tier]
    print(loot_ref.prefab)
    if loot_ref.prefab and loot_ref.prefab ~= "" then
        local guaranteed_loot = SpawnPrefab(loot_ref.prefab)

        local num
        if loot_ref.num then
            num = loot_ref.num
        elseif loot_ref.nummin then
            num = math.random(loot_ref.nummin,loot_ref.nummax)
        end

        if guaranteed_loot.components.stackable and num then
            guaranteed_loot.components.stackable:SetStackSize(num)
        elseif num and num > 1 then -- Asking for multiple but it's not stackable (gnarwail horns for example)
            for i = 1,(num-1) do
                local guaranteed_loot2 = SpawnPrefab(loot_ref.prefab)
                ModifyLoot(guaranteed_loot2,loot_ref)
                table.insert(loots,guaranteed_loot2)
            end
        end
        ModifyLoot(guaranteed_loot,loot_ref)
        table.insert(loots,guaranteed_loot)
    end
    -- Random loot time
    local num_random = #random_loots[color][tier]
    local loot_ref = random_loots[color][tier][math.random(1,num_random)]
    print(loot_ref.prefab)
    if loot_ref.prefab and loot_ref.prefab ~= "" then
        local random_loot = SpawnPrefab(loot_ref.prefab)
        local num
        if loot_ref.num then
            num = loot_ref.num
        elseif loot_ref.nummin then
            num = math.random(loot_ref.nummin,loot_ref.nummax)
        end

        if random_loot.components.stackable and num then
            random_loot.components.stackable:SetStackSize(num)
        elseif num and num> 1 then -- Asking for multiple but it's not stackable (gnarwail horns for example)
            for i = 1,(num-1) do
                local random_loot2 = SpawnPrefab(loot_ref.prefab)
                ModifyLoot(random_loot2,loot_ref)
                table.insert(loots,random_loot2)
            end
        end
        ModifyLoot(random_loot,loot_ref)
        table.insert(loots,random_loot)   
    end
    return loots
end

local function PickedUpBundle(bundle)
    local scale = bundle.scale
    if scale then
        if scale.current_gem then
            scale.current_gem:Remove()
            scale.current_gem = nil
            if scale.mcrusk then
                if scale.mcrusk.components.sleeper:IsAsleep() then
                    scale.mcrusk.components.sleeper:WakeUp()
                end
                scale.mcrusk.sg:GoToState("take_gem")
                if scale.mcrusk.trading then
                    scale.mcrusk.trading:Cancel()
                    scale.mcrusk.trading = nil              
                end
                scale.mcrusk.trading = scale.mcrusk:DoTaskInTime(60*8,function(mcrusk) -- Return to his normal pensiveness after a day. Make him happy if he's doing business
                    mcrusk.trading:Cancel()
                    mcrusk.trading = nil
                end)
            end
        else
            scale.AnimState:PlayAnimation("left_out")
            scale.AnimState:PushAnimation("idle",false)
        end
        scale.bundle = nil
    end
    bundle.persists = true
    bundle.Follower:StopFollowing()
    bundle.AnimState:SetFinalOffset(0)
    bundle.scale = nil
    
    bundle:RemoveEventCallback("onpickup",PickedUpBundle)
    bundle:RemoveEventCallback("unwrapped",PickedUpBundle)
end

local function MakeBundle(inst)
    if inst.current_gem then
        local bundle = SpawnPrefab("um_rusk_bundle")
        bundle.persists = false
        bundle.components.unwrappable:WrapItems(GetLoot(inst.current_gem))
        inst.bundle = bundle
        bundle.scale = inst
        bundle.Transform:SetPosition(inst.Transform:GetWorldPosition())
        bundle:Hide()
        bundle.components.inventoryitem.canbepickedup = false
        
        bundle:ListenForEvent("onpickup",PickedUpBundle)
        bundle:ListenForEvent("unwrapped",PickedUpBundle)
    end
end

local function AssessTheScales(inst)
    if not inst.bundle then
        MakeBundle(inst)
    end
    local bundle = inst.bundle
    inst:DoTaskInTime(0,function(inst) 
        bundle:Show()
        bundle.components.inventoryitem.canbepickedup = true
        bundle.entity:AddFollower()
        local x, y, z = inst.AnimState:GetSymbolPosition("plateleft", 80, 25, 0)
        bundle.Transform:SetPosition(x,y,z)
        bundle.Follower:FollowSymbol(inst.GUID,"plateleft",80,25,0)
        bundle.AnimState:SetFinalOffset(1)
        bundle.components.inventoryitem:OnDropped()
    end)

    if inst.current_gem then
        inst.AnimState:PlayAnimation("right_out")
        inst.AnimState:PushAnimation("idle",false)
    else
        inst.AnimState:PlayAnimation("left_in")
        inst.AnimState:PushAnimation("left_idle",false)
    end

    inst.mcrusk.should_place = nil
end

local function OnRefuseItem(inst, giver, item)
    inst.AnimState:PlayAnimation("shake")
    inst.AnimState:PushAnimation("idle",false)
end

local function AbleToAcceptTest(inst, item, giver)
    if inst.current_gem then
        return false
    end
	if not item:HasTag("gemology_gem") then
		OnRefuseItem(inst, giver, item)
        return false
	end
	return true
end

local function AcceptTest(inst, item, giver)
    return item:HasTag("gemology_gem")
end

local function PickedUpGem(item)
    local scale = item.scale
    if scale then
        if scale.bundle then
            scale.bundle:Remove()
            scale.bundle = nil
            if scale.mcrusk and not scale.mcrusk.should_place then
                if scale.mcrusk.components.sleeper:IsAsleep() then
                    scale.mcrusk.components.sleeper:WakeUp()
                end
                scale.mcrusk.sg:GoToState("take_gem")
            end
        else
            scale.AnimState:PlayAnimation("right_out")
            scale.AnimState:PushAnimation("idle",false)
        end
        scale.current_gem = nil
    end
    item.Follower:StopFollowing()
    item.AnimState:SetFinalOffset(0)
    item.scale = nil
    item.persists = true
    item:RemoveEventCallback("onpickup",PickedUpGem)
end

local function OnGetItemFromPlayer(inst,giver,item)
    
    inst.AnimState:PlayAnimation("right_in")
    inst.AnimState:PushAnimation("right_idle",false)
    --inst.components.gemologyscanner:Scan(item, giver)

    -- AXE If this isn't run, the gem will be invisible on the scale
    inst:DoTaskInTime(0,function(inst) 
        if not item.Follower then
            item.entity:AddFollower()
        end
        item.persists = false
        item.Transform:SetPosition(inst.Transform:GetWorldPosition())
        item.Follower:FollowSymbol(inst.GUID,"plateright",75,25,0)
        item.AnimState:SetFinalOffset(1)
        item.components.inventoryitem:OnDropped()
    end)
    if inst.mcrusk then
        inst.mcrusk.should_place = true
    end

    item:ListenForEvent("onpickup",PickedUpGem)
    -- Store for reference elsewhere
    inst.current_gem = item
    item.scale = inst
    -- Make the bundle prefab ahead of time and spawn it somewhere else so that the server can initialize
    MakeBundle(inst)
end


local function BecomeReal(inst)
    MakeObstaclePhysics(inst, 0.2)
    inst.components.trader.enabled = true
    inst:Show()
    if TheWorld.components.um_mcrusk_manager and not TheWorld.components.um_mcrusk_manager.mcrusk_is_mad then
        inst.mcrusk = SpawnPrefab("um_mcrusk")
        inst.mcrusk.Transform:SetPosition(inst.Transform:GetWorldPosition())
        inst.mcrusk.scale = inst -- Other references
        inst.mcrusk.components.homeseeker.home = inst -- Homeseeker

        inst.cuddles = SpawnPrefab("um_cuddles")
        inst.cuddles.Transform:SetPosition(inst.Transform:GetWorldPosition())
        inst.cuddles.components.homeseeker.home = inst -- Homeseeker
        inst.cuddles.scale = inst -- Other references
    end
end

local function BecomeFake(inst)
    inst.Physics:ClearCollisionMask()
    inst.components.trader.enabled = false
    if inst.current_gem then
        inst.current_gem:Remove()
        inst.current_gem = nil
    end
    if inst.bundle then
        inst.bundle:Remove()
        inst.bundle = nil
    end
    inst:Hide()

    -- Todo - if this is on-screen, make it use the lazy deserter effect to remove
    if inst.mcrusk then
        inst.mcrusk:Remove()
        inst.mcrusk = nil
    end
    if inst.cuddles then
        inst.cuddles:Remove()
        inst.cuddles = nil
    end
end

local function DetermineStatus(inst)
    if inst.should_show then
        BecomeReal(inst)
    else
        BecomeFake(inst)
    end
end

local function TellMcRuskManager(inst)
    if TheWorld.components.um_mcrusk_manager and TheWorld.components.um_mcrusk_manager.mcrusk_camps then
        table.insert(TheWorld.components.um_mcrusk_manager.mcrusk_camps,inst) -- The inst is not *saved in this table. It's just here for temporary reference.
    end
end

local function NoEnts(pt)
    return #TheSim:FindEntities(pt.x,0,pt.z,4) == 0 -- No ents for a whole tile
end

local function PlaceSigns(inst)
    local x,y,z = inst.Transform:GetWorldPosition()
    local pt = inst:GetPosition()
    for i = 1,6 do
        local offset = FindWalkableOffset(pt,math.random((i-1),i)/6 * TWOPI, 64, 68, false, true, function(pt)
                    return NoEnts(pt)
                end)
        if offset then
            SpawnPrefab("um_mcrusk_signs").Transform:SetPosition(x+offset.x,0,z+offset.z)
        end
    end
end

local function TeleportAway(inst)
    if inst.mcrusk then
        inst.mcrusk.Physics:ClearCollisionMask()
        local poof = SpawnPrefab("townportalsandcoffin_fx")
        poof.Transform:SetScale(1.1,1.1,1.1)
        poof.Transform:SetPosition(inst.mcrusk.Transform:GetWorldPosition())
        inst:DoTaskInTime(1.6,function(inst)
            if inst.mcrusk then
                inst.mcrusk:Remove()
                inst.mcrusk = nil
            end
        end)
    end

    if inst.cuddles then
        inst.cuddles.Physics:ClearCollisionMask()
        local poof = SpawnPrefab("townportalsandcoffin_fx")
        poof.Transform:SetScale(1.5,1.3,1.5)
        poof.Transform:SetPosition(inst.cuddles.Transform:GetWorldPosition())
        inst:DoTaskInTime(1.6,function(inst)
            if inst.cuddles then
                inst.cuddles:Remove()
                inst.cuddles = nil
            end
        end)
    end

    -- Should swing back after items are disappearing
    if inst.bundle and inst.current_gem then
        inst.AnimState:PlayAnimation("idle",false)   
    elseif inst.current_gem then
        inst.AnimState:PlayAnimation("right_out")
        inst.AnimState:PushAnimation("idle",false)   
    elseif inst.bundle then
        inst.AnimState:PlayAnimation("left_out")
        inst.AnimState:PushAnimation("idle",false)
    end

    if inst.bundle then
        local poof = SpawnPrefab("townportalsandcoffin_fx")
        poof.Transform:SetScale(0.3,0.3,0.3)
        poof.entity:AddFollower()
        poof.Follower:FollowSymbol(inst.GUID,"plateleft",75,25,0)
        inst:DoTaskInTime(1.6,function(inst)
            if inst.bundle then
                inst.bundle:Remove()
                inst.bundle = nil
            end
        end)
    end
    if inst.current_gem then
        local poof = SpawnPrefab("townportalsandcoffin_fx")
        poof.Transform:SetScale(0.3,0.3,0.3)
        poof.entity:AddFollower()
        poof.Follower:FollowSymbol(inst.GUID,"plateright",80,25,0)
        inst:DoTaskInTime(1.6,function(inst)
            if inst.current_gem then
                inst.current_gem:Remove()
                inst.current_gem = nil
            end
        end)
    end
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    --inst.entity:AddMiniMapEntity()
    inst.entity:AddNetwork()
    MakeObstaclePhysics(inst, 0.2)
    inst.AnimState:SetBuild("scale")
    inst.AnimState:SetBank("macrusk_scale")

    --inst.MiniMapEntity:SetIcon("um_mcrusk_trophy.tex")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end
    inst.AnimState:PlayAnimation("idle")

    inst:AddComponent("inspectable")

    inst:AddComponent("trader")
    inst.components.trader:SetAbleToAcceptTest(AbleToAcceptTest)
    inst.components.trader:SetAcceptTest(AcceptTest)
    inst.components.trader.onaccept = OnGetItemFromPlayer
    inst.components.trader.onrefuse = OnRefuseItem    
    inst.components.trader.deleteitemonaccept = false


    --inst:DoTaskInTime(0,DetermineStatus)
    inst.DetermineStatus = DetermineStatus
    inst.PlaceSigns = PlaceSigns
    inst.AssessTheScales = AssessTheScales
    inst.TeleportAway = TeleportAway

    TellMcRuskManager(inst)

    inst.OnSave = function(inst,data)
        data.should_show = inst.should_show
        data.prev_show = inst.prev_show
    end

    inst.OnLoad = function(inst,data)
        if data and data.should_show then
            inst.should_show = data.should_show
            print("loaded showing")
        end
        if data and data.prev_show then
            inst.prev_show = data.prev_show
        end
    end

    --inst:AddComponent("gemologyscanner")

    return inst
end

return Prefab("um_mcrusk_scale",fn,assets)

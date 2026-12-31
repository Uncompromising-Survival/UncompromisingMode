require "prefabutil" -- for the MakePlacer function

local assets = {
    Asset("ANIM", "anim/um_goo_blue.zip"),
}

local function FxAppear(inst)
    SpawnPrefab("blueberryexplosion").Transform:SetPosition(inst.Transform:GetWorldPosition())
    SpawnPrefab("blueberrypuddle").Transform:SetPosition(inst.Transform:GetWorldPosition())
    inst:AddTag("plant")
end

local mine_test_tags = {"monster", "character", "animal"}
local mine_must_tags = {"_combat"}
local mine_no_tags = {"notraptrigger", "flying", "ghost", "playerghost", "plantkin"}

local function BurnToTheGround(inst)
    local burnable = inst.components.burnable or MakeSmallBurnable(inst)
    burnable:SetBurnTime(0.5)
    burnable.canlight = true
    burnable:SetOnBurntFn(function(inst)
        inst:Remove()
    end)

    if inst.components.propagator then
        inst.components.propagator:StopSpreading()
    end
end

local function DisableBurn(inst)
    if inst.components.burnable then
        if inst.components.burnable:IsBurning() then
            inst.components.burnable:Extinguish()
        end
        inst:RemoveComponent("burnable")
    end
    if inst.components.propagator then
        inst:RemoveComponent("propagator")
    end
end

local on_blueberry_mine
local on_blueberry_dug_up

local function ToDigOrNotToDig(inst)
    if not inst.components.workable then return end
    local winter = TheWorld.state.iswinter
    if inst.harvestable == "full" then
        inst.components.workable:SetWorkAction(winter and ACTIONS.MINE or ACTIONS.DIG)
        inst.components.workable:SetWorkLeft(1)
        inst.components.workable:SetOnFinishCallback(winter and on_blueberry_mine or on_blueberry_dug_up)
        inst.components.workable:SetWorkable(true)
        DisableBurn(inst)
    else
        inst.components.workable:SetWorkable(false)
        inst:AddTag("plant")
        BurnToTheGround(inst)
    end
end

local function on_deactivate(inst)
    -- if inst.components.lootdropper ~= nil then
    -- if inst.harvestable == "full" then
    -- if math.random() > 0.1 then
    inst.components.lootdropper:SpawnLootPrefab("giant_blueberry")
    -- local x, y, z = inst.Transform:GetWorldPosition()
    -- local otherbombs = TheSim:FindEntities(x, y, z, 1.1*TUNING.STARFISH_TRAP_RADIUS, {"blueberrybomb"}, mine_no_tags)
    -- for i, target in ipairs(otherbombs) do
    -- if target ~= inst and target.components.mine and not target.components.mine.issprung and not target.froze then
    -- target.components.mine:Explode(target)
    -- end
    -- end
    -- else
    -- local berryman = SpawnPrefab("fruitbat")
    -- berryman.Transform:SetPosition(inst.Transform:GetWorldPosition())
    -- end
    -- end
    -- end
    if inst.harvestable == "regrow" then
        inst:Remove()
    else
        inst.components.workable:SetWorkLeft(1)
        inst.harvestable = "regrow"
        ToDigOrNotToDig(inst)
    end
end

local function OnPickedFn(inst, picker)
    if not inst.components.mine.issprung then
        inst.components.mine:Explode()
    end
    on_deactivate(inst)
    inst.AnimState:PlayAnimation("dig")
    inst.AnimState:PushAnimation("spawn")
    inst.AnimState:PushAnimation("trap_idle")
    inst.components.workable:SetWorkable(true)
end

on_blueberry_dug_up = function(inst, digger)
    if inst.harvestable == "full" then
        if not inst.components.mine.issprung then
            inst.components.mine:Explode()
        end
        on_deactivate(inst)
        inst.AnimState:PlayAnimation("dig")
        inst.AnimState:PushAnimation("spawn")
        inst.AnimState:PushAnimation("trap_idle")
        --inst.components.workable:SetWorkable(false)
        inst:AddTag("plant")
        --inst:DoTaskInTime(5, function(inst)
        --inst.components.workable:SetWorkable(true)
        --end)
    else
        --inst:Remove()
    end
end

local function MakeNotWinter(inst)
    inst.components.mine:SetRadius(TUNING.STARFISH_TRAP_RADIUS * 1.1)
    inst.froze = nil
    ToDigOrNotToDig(inst)
end

local function MakeWinter(inst)
    inst.components.mine:SetRadius(TUNING.STARFISH_TRAP_RADIUS * 0)
    ToDigOrNotToDig(inst)
end

local function Freeze(inst)
    if TheWorld.state.iswinter then
        MakeWinter(inst)
        if inst.harvestable == "full" then
            inst.AnimState:PlayAnimation("freeze")
            inst.froze = true
        end
    else
        MakeNotWinter(inst)
    end
end

local function Melt(inst)
    MakeNotWinter(inst)
    inst.AnimState:PlayAnimation("melt")
    inst.AnimState:PushAnimation("idle"..math.random(1, 4))
end

local function on_anim_over(inst)
    if inst.components.mine.issprung then return end
    local winter = TheWorld.state.iswinter
    if inst.froze then
        if inst.harvestable == "full" and winter then
            inst.AnimState:PushAnimation("idle_frozen")
        elseif not winter then
            Melt(inst)
        end
    elseif not winter then
        inst.AnimState:PushAnimation("idle"..math.random(1, 4))
    end
end

-- Copied from mine.lua to emulate its mine test.
local mine_test_fn = function(target, inst)
    return not (target.components.health ~= nil and target.components.health:IsDead())
        and (target.components.combat ~= nil and target.components.combat:CanBeAttacked(inst))
end

local function do_snap(inst)
    if inst.harvestable == "full" then
        inst.AnimState:PushAnimation("spawn")
        inst.AnimState:PushAnimation("trap_idle")
        inst.SoundEmitter:PlaySound("wintersfeast2019/creatures/gingerbread_vargr/splat", nil, 2)
        inst.SoundEmitter:PlaySound("turnoftides/creatures/together/starfishtrap/trap")

        FxAppear(inst)
        -- Do an AOE attack, based on how the combat component does it.
        local x, y, z = inst.Transform:GetWorldPosition()
        local target_ents = TheSim:FindEntities(x, y, z, 1.1 * TUNING.STARFISH_TRAP_RADIUS, mine_must_tags, mine_no_tags, mine_test_tags)
        for i, target in ipairs(target_ents) do
            if target ~= inst and target.entity:IsVisible() and mine_test_fn(target, inst) then
                target.components.combat:GetAttacked(inst, TUNING.STARFISH_TRAP_DAMAGE)
            end
        end
        local otherbombs = TheSim:FindEntities(x, y, z, 3 * TUNING.STARFISH_TRAP_RADIUS, {"blueberrybomb"}, mine_no_tags)
        for i, target in ipairs(otherbombs) do
            if target ~= inst and target.components.mine and not target.components.mine.issprung and not target.froze then
                target.components.mine:Explode(target)
            end
        end
        inst.harvestable = "regrow"
        ToDigOrNotToDig(inst)
    end
    if inst._snap_task ~= nil then
        inst._snap_task:Cancel()
        inst._snap_task = nil
    end
end

local function Regrow(inst)
    inst.components.mine:SetRadius(TUNING.STARFISH_TRAP_RADIUS * 1.1)
    inst.components.mine:Reset()
    inst.harvestable = "full"
    ToDigOrNotToDig(inst)
    inst:RemoveTag("plant")
end

local function CheckTimeRegrow(inst, data)
    if data and data.name == "regrow" then
        if TheWorld.state.iswinter then
            inst.pendingregrow = true
        else
            Regrow(inst)
        end
    end
end

local function start_reset_task(inst)
    UMCommonFns.RestartTimer(inst, {name = "regrow", time = 3840})
end

local function on_explode(inst, target)
    inst.AnimState:PlayAnimation("trap")
    inst.components.mine:SetRadius(TUNING.STARFISH_TRAP_RADIUS * 1.1) --Gotta Reset
    inst:RemoveEventCallback("animover", on_anim_over)
    if not inst._snap_task then
        inst._snap_task = inst:DoTaskInTime(40 * FRAMES, do_snap)
    end
    start_reset_task(inst)
end

local function on_reset(inst)
    inst:ListenForEvent("animover", on_anim_over)
    inst.AnimState:PlayAnimation("reset")
    inst.SoundEmitter:PlaySound("turnoftides/creatures/together/starfishtrap/idle")
    inst.AnimState:PushAnimation("idle"..math.random(1, 4))
end

local function on_sprung(inst)
    inst.AnimState:PlayAnimation("trap_idle", true)
    inst.AnimState:SetTime(math.random() * inst.AnimState:GetCurrentAnimationLength())
    inst:RemoveEventCallback("animover", on_anim_over)
    inst:AddTag("plant")
    start_reset_task(inst)
end

local function get_status(inst)
    return inst.components.mine.issprung and "REGROWING" or inst.froze and "FROZE" or "READY"
end

local function calculate_mine_test_time()
    return TUNING.STARFISH_TRAP_TIMING.BASE + (math.random() * TUNING.STARFISH_TRAP_TIMING.VARIANCE) --This will be the "regrow" period of the blueberry, will extend it to be much longer.
end

local function on_save(inst, data)
    if inst._reset_task then
        local remaining_task_time = inst._reset_task_end_time - GetTime()
        if remaining_task_time >= 0 then
            data.reset_task_time_remaining = remaining_task_time
        end
    end
    data.froze = inst.froze
    data.harvestable = inst.harvestable
    data.pendingregrow = inst.pendingregrow
end

on_blueberry_mine = function(inst)
    if not inst.components.mine.issprung then
        inst.components.mine:Explode()
    end
    inst.components.lootdropper:SpawnLootPrefab("ice")
    local x, y, z = inst.Transform:GetWorldPosition()
    local players = TheSim:FindEntities(x, y, z, 1.5, {"player"}, {"ghost"})
    for i, v in ipairs(players) do
        if v.components.moisture ~= nil then
            v.components.moisture:DoDelta(5)
        end
    end
    start_reset_task(inst)
    FxAppear(inst)
    inst.AnimState:PlayAnimation("mine")
    inst.AnimState:PushAnimation("spawn")
    inst.AnimState:PushAnimation("trap_idle")
    inst.harvestable = "regrow"
    inst.froze = nil
    ToDigOrNotToDig(inst)
end

local function on_load(inst, data)
    if data then
        if data.harvestable then
            inst.harvestable = data.harvestable
        end
        if data.reset_task_time_remaining then
            if inst._reset_task then
                inst._reset_task:Cancel()
            end
            inst._reset_task = inst:DoTaskInTime(data.reset_task_time_remaining, on_reset)
            inst._reset_task_end_time = GetTime() + data.reset_task_time_remaining
        end
        if data.pendingregrow then
            inst.pendingregrow = data.pendingregrow
        end
    end
    Freeze(inst)
end

local function OnSeasonChange(inst, season)
    if season == SEASONS.WINTER then
        if not inst.froze and not inst.freezingtask then
            inst.freezingtask = inst:DoTaskInTime(3 + math.random(0, 15), function(_inst)
                Freeze(_inst)
                _inst.freezingtask = nil
            end)
        end
    else
        if inst.pendingregrow or inst.harvestable == "regrow" and not inst.components.timer:TimerExists("regrow") then
            Regrow(inst)
        end
        if inst.harvestable == "full" and inst.froze and not inst.thawingtask then
            inst:RemoveEventCallback("animover", on_anim_over)
            inst.thawingtask = inst:DoTaskInTime(3 + math.random(0, 15), function(_inst)
                if inst.harvestable == "full" and _inst.froze then
                    Melt(_inst)
                end
                _inst:ListenForEvent("animover", on_anim_over)
                _inst.thawingtask = nil
            end)
        end
    end
end

local function blueberryplant()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddNetwork()
    inst.entity:AddMiniMapEntity()
    inst.MiniMapEntity:SetIcon("blueberryplant.tex")

    inst.AnimState:SetBank("blueberryplant")
    inst.AnimState:SetBuild("blueberryplant")
    inst.AnimState:PlayAnimation("idle"..math.random(1, 4), true)

    inst:AddTag("trap")
    inst:AddTag("blueberrybomb")
    inst:AddTag("trapdamage")
    inst:AddTag("birdblocker")
    if inst.harvestable == "regrow" then
        inst:AddTag("plant") --Wormwood will lose sanity collecting them otherwise...
    end

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:DoTaskInTime(math.random() * (10 * math.random()), function(inst)
        local x, y, z = inst.Transform:GetWorldPosition()

        local pitchers = TheSim:FindEntities(x, y, z, 50, { "pitcherplant" })

        if pitchers == nil or #pitchers < 1 then
            SpawnPrefab("pitcherplant").Transform:SetPosition(x, y, z)
        end
    end)

    inst:AddComponent("inspectable")
    inst.components.inspectable.nameoverride = "BLUEBERRYPLANT"
    inst.components.inspectable.getstatus = get_status

    inst:AddComponent("lootdropper")

    -- inst:AddComponent("pickable")
    -- inst.components.pickable:SetUp(nil, 0)
    -- inst.components.pickable.onpickedfn = OnPickedFn
    -- inst.components.pickable.max_cycles  = TUNING.JUNK_PILE_STAGES
    -- inst.components.pickable.cycles_left = TUNING.JUNK_PILE_STAGES
    -- inst.components.pickable.picksound = "dontstarve/wilson/pickup_reeds"

    inst:AddComponent("workable")
    inst.components.workable:SetWorkAction(ACTIONS.DIG)
    inst.components.workable:SetWorkLeft(1)
    inst.components.workable:SetOnFinishCallback(on_blueberry_dug_up)
    inst.components.workable:SetWorkable(true)

    inst:AddComponent("hauntable")
    inst.components.hauntable.hauntvalue = TUNING.HAUNT_TINY

    inst:AddComponent("mine")
    inst.components.mine:SetRadius(TUNING.STARFISH_TRAP_RADIUS * 1.1)
    inst.components.mine:SetAlignment("plantkin") -- blueberries trigger on EVERYTHING on the ground, players and non-players alike.
    inst.components.mine:SetOnExplodeFn(on_explode)
    inst.components.mine:SetOnResetFn(on_reset)
    inst.components.mine:SetOnSprungFn(on_sprung)
    inst.components.mine:SetOnDeactivateFn(on_deactivate)
    inst.components.mine:SetTestTimeFn(calculate_mine_test_time)
    inst.components.mine:SetReusable(false)

    Regrow(inst)

    -- Stop the blueberries from idling in unison.
    inst.AnimState:SetTime(math.random(0.1, 0.3) * inst.AnimState:GetCurrentAnimationLength())

    inst:AddComponent("timer")
    inst:ListenForEvent("timerdone", CheckTimeRegrow)
    -- Start the task for the characterizing additional idles.
    inst:ListenForEvent("animover", on_anim_over)

    inst:DoTaskInTime(0, function(inst) if not inst.harvestable then inst.harvestable = "full" end end)

    inst.OnSave = on_save
    inst.OnLoad = on_load

    inst:WatchWorldState("season", OnSeasonChange)
    OnSeasonChange(inst, TheWorld.state.season)

    return inst
end

local function on_deploy(inst, position, deployer)
    local new_trap_starfish = SpawnPrefab("blueberryplant")
    if new_trap_starfish ~= nil then
        -- Dropped and deployed starfish traps shouldn't spawn in a reset state (or they'll bite the deployer).
        new_trap_starfish.AnimState:PlayAnimation("trap_idle")
        new_trap_starfish.components.mine:Spring()

        new_trap_starfish.Transform:SetPosition(position:Get())
        new_trap_starfish.SoundEmitter:PlaySound("dontstarve/common/plant")

        inst:AddTag("plant")
        inst:Remove()
    end
end

local function blueberryflower()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst.AnimState:SetBank("blueberryplant")
    inst.AnimState:SetBuild("blueberryplant")
    inst.AnimState:PlayAnimation("inactive", true)

    MakeInventoryFloatable(inst, "med")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    -- Stop the blueberries from idling in unison.
    inst.AnimState:SetTime(math.random() * inst.AnimState:GetCurrentAnimationLength())

    inst:AddComponent("inspectable")
    inst.components.inspectable.nameoverride = "blueberryflower"

    inst:AddComponent("inventoryitem")
    inst.components.inventoryitem:InheritMoisture(100, true)

    inst:AddComponent("stackable")
    inst.components.stackable.maxsize = TUNING.STACK_SIZE_LARGEITEM

    inst:AddComponent("deployable")
    inst.components.deployable.ondeploy = on_deploy

    return inst
end

local function blueberryexplosion()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst.Transform:SetScale(1.5, 1.5, 1.5)
    inst.AnimState:SetBank("treegrowthsolution")
    inst.AnimState:SetBuild("um_goo_blue")
    inst.AnimState:PlayAnimation("use", false)

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:ListenForEvent("animover", function(inst) inst:Remove() end)

    inst.persists = false

    return inst
end

local no_slow = { "INLIMBO", "notarget", "playerghost", "wall", "shadow", "shadowchesspiece", "trap" }
local no_slow_players = ConcatArrays({ "companion", "abigail", "shadowminion", "player" }, no_slow)
local function ApplySlows(inst)
    local x, y, z = inst.Transform:GetWorldPosition()
    local ents = TheSim:FindEntities(x, y, z, 3, { "_combat" }, inst.playermade and no_slow_players or no_slow)
    for i, v in ipairs(ents) do
        local debuffkey = inst.prefab
        if v.components.locomotor and not v.um_boomslowtask then
            v.components.locomotor:SetExternalSpeedMultiplier(v, debuffkey, .5)
            v.um_boomslowtask = v:DoPeriodicTask(1, function(guy, playermade)
                if not FindEntity(guy, 3, function(ent) return (playermade or not ent.playermade) and ent.prefab == "blueberrypuddle" end) then
                    if guy.components.locomotor then
                        guy.components.locomotor:RemoveExternalSpeedMultiplier(guy, debuffkey)
                    end
                    if guy.um_boomslowtask then
                        guy.um_boomslowtask:Cancel()
                        guy.um_boomslowtask = nil
                    end
                end
            end, nil, inst.playermade)
        end
    end
end

local function blueberrypuddle()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()
    inst.entity:AddSoundEmitter()

    MakeInventoryPhysics(inst)

    inst.Transform:SetScale(1.5, 1.5, 1.5)
    inst.AnimState:SetBank("treegrowthsolution")
    inst.AnimState:SetBuild("um_goo_blue")
    inst.AnimState:SetOrientation(ANIM_ORIENTATION.OnGround)
    inst.AnimState:SetLayer(LAYER_BACKGROUND)
    inst.AnimState:PlayAnimation("pre_idle")
    inst.AnimState:PushAnimation("idle", false)

    inst.Transform:SetRotation(math.random(360))

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddTag("can_sink_in_lava")

    inst:ListenForEvent("animover", function(inst) inst.AnimState:SetDeltaTimeMultiplier(.2) end)
    inst:ListenForEvent("animqueueover", function(inst) inst:Remove() end)

    inst.persists = false

    inst:DoPeriodicTask(.5, ApplySlows)

    return inst
end

return Prefab("blueberryplant", blueberryplant, assets),
    Prefab("blueberryflower", blueberryflower),
    MakePlacer("blueberryflower_placer", "star_trap", "star_trap", "trap_idle"),
    Prefab("blueberryexplosion", blueberryexplosion),
    Prefab("blueberrypuddle", blueberrypuddle)
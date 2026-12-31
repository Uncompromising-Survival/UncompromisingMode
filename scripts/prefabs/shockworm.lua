--[[
    The worm should wander around looking for fights until it finds a "home".
    A good home will look like a place with multiple other items that have the pickable
    component so the worm can set up a lure nearby.

    Once the worm has found a good home it will hang around that area and
    feed off of the plants and creatures that are nearby.

    If the player tries to interact with the worm's lure or
    approaches the worm while it isn't in a lure state it will strike.

    Spawn a dirt mound that must be dug up to get loot?
]]
local RuinsRespawner = require "prefabs/ruinsrespawner"

local assets =
{
    Asset("ANIM", "anim/worm.zip"),
    Asset("ANIM", "anim/shockworm.zip"),
    Asset("SOUND", "sound/worm.fsb"),
    Asset("SCRIPT", "scripts/prefabs/ruinsrespawner.lua"),
}

local prefabs =
{
    "monstermeat",
    "zaspberry",
    "worm_ruinsrespawner_inst",
    "sparks",
}

local brain = require("brains/shockwormbrain")

local MAX_LIGHT_FRAME = 20

local function OnUpdateLight(inst, dframes)
    local done
    if inst._islighton:value() then
        local frame = inst._lightframe:value() + dframes
        done = frame >= MAX_LIGHT_FRAME
        inst._lightframe:set_local(done and MAX_LIGHT_FRAME or frame)
    else
        local frame = inst._lightframe:value() - dframes
        done = frame <= 0
        inst._lightframe:set_local(done and 0 or frame)
    end

    inst.Light:SetRadius((1.5 * inst._lightframe:value() / MAX_LIGHT_FRAME))

    if TheWorld.ismastersim then
        inst.Light:Enable(inst._lightframe:value() > 0)
    end

    if done then
        inst._lighttask:Cancel()
        inst._lighttask = nil
    end
end

local function OnLightDirty(inst)
    if inst._lighttask == nil then
        inst._lighttask = inst:DoPeriodicTask(FRAMES, OnUpdateLight, nil, 1)
    end
    OnUpdateLight(inst, 0)
end

local function turnonlight(inst)
    inst._islighton:set(true)
    inst._lightframe:set(inst._lightframe:value())
    OnLightDirty(inst)
end

local function turnofflight(inst)
    inst._islighton:set(false)
    inst._lightframe:set(inst._lightframe:value())
    OnLightDirty(inst)
end

local function IsAlive(guy)
    return guy.components.health ~= nil and not guy.components.health:IsDead()
end

local function retargetfn(inst)
    --Don't search for targets when you're luring. Targets will come to you.
    return not inst.sg:HasStateTag("lure")
        and (FindEntity(
                inst,
                TUNING.WORM_TARGET_DIST,
                IsAlive,
                { "_combat", "_health" }, -- see entityscript.lua
                { "prey", "worm", "INLIMBO", "tentacle" },
                { "character", "monster", "animal" }
            ) or
            FindEntity(
                inst,
                TUNING.WORM_TARGET_DIST / 4,
                IsAlive,
                { "_combat", "_health" }, -- see entityscript.lua
                { "prey", "worm", "INLIMBO" },
                { "character", "monster", "animal" }
            )
        )
        or nil
end

local function shouldKeepTarget(inst, target)
    if inst.sg:HasStateTag("lure") or
        target == nil or
        not target:IsValid() or
        target.components.health == nil or
        target.components.health:IsDead() then
        return false
    end

    local home = inst.components.knownlocations:GetLocation("home")
    return home ~= nil
        and target:GetDistanceSqToPoint(home) < TUNING.WORM_CHASE_DIST * TUNING.WORM_CHASE_DIST
        or target:IsNear(inst, TUNING.WORM_CHASE_DIST)
end

local function IsAlly(inst, guy)
    -- Prevents lightning from forking from a Depth Eel's target to other Depth Worms.
    return UMCommonFns.IsAlly(inst, guy, { "worm" })
end

local function onpickedfn(inst, target)
    --V2C: need to check valid target because this
    --     also gets queued up via a delayed task.
    if target ~= nil and target:IsValid() then
        inst.components.combat:SetTarget(target)
        inst:FacePoint(target:GetPosition())
        inst.components.combat:TryAttack(target)
    end

    if inst.attacktask ~= nil then
        inst.attacktask:Cancel()
        inst.attacktask = nil
    end
end

local function displaynamefn(inst)
    return
        STRINGS.NAMES[
        (inst:HasTag("lure") and "WORM_PLANT") or
        (inst:HasTag("dirt") and "WORM_DIRT") or
        "SHOCKWORM"
        ]
end

local function getstatus(inst)
    return (inst:HasTag("lure") and "PLANT")
        or (inst:HasTag("dirt") and "DIRT")
        or "WORM"
end

local function areaislush(x, y, z)
    return #TheSim:FindEntities(x, y, z, 7, { "pickable" }, { "INLIMBO" }) >= 3
end

local function notclaimed(x, y, z)
    --(1 because this will always find yourself)
    return #TheSim:FindEntities(x, y, z, 30, { "worm" }) <= 1
end

local function LookForHome(inst)
    if inst.components.knownlocations:GetLocation("home") ~= nil then
        inst.HomeTask:Cancel()
        inst.HomeTask = nil
        return
    end

    local map = TheWorld.Map
    local x, y, z = inst.Transform:GetWorldPosition()

    for i = 1, 30 do
        local s = i / 32 --(num/2) -- 32.0
        local a = math.sqrt(s * 512)
        local b = math.sqrt(s) * 30
        local x1 = x + math.sin(a) * b
        local z1 = z + math.cos(a) * b

        if map:IsAboveGroundAtPoint(x1, 0, z1) and areaislush(x1, 0, z1) and notclaimed(x1, 0, z1) then
            --Yay! Set this as my home
            inst.components.knownlocations:RememberLocation("home", Vector3(x1, 0, z1))
            return
        end
    end
end

local function playernear(inst, player)
    if inst.attacktask == nil and inst.sg:HasStateTag("lure") then
        inst.attacktask = inst:DoTaskInTime(2 + math.random(), onpickedfn, player)
    end
end

local function playerfar(inst)
    if inst.attacktask ~= nil then
        inst.attacktask:Cancel()
        inst.attacktask = nil
    end
end

local function IsWorm(dude)
    return dude:HasTag("worm") and not dude.components.health:IsDead()
end

local function ShockWormOnAttacked(inst, data)
    if not data then return end
    local attacker, weapon = data.attacker, data.weapon
    if attacker then
        if attacker.components.health and not attacker.components.health:IsDead() and data.stimuli ~= "soul"
            and not IsRangedWeapon(weapon) and not (attacker.components.inventory and attacker.components.inventory:IsInsulated())
            and not attacker:HasTag("catapult") then
            local damage_mult = 1
            if not IsEntityElectricImmune(attacker) then
                damage_mult = TUNING.ELECTRIC_DAMAGE_MULT + TUNING.ELECTRIC_WET_DAMAGE_MULT * attacker:GetWetMultiplier()
            end
            attacker.components.combat:GetAttacked(inst, damage_mult * TUNING.WORM_DAMAGE / 5, nil, "electric")
        end

        inst.components.combat:SetTarget(attacker)
        inst.components.combat:ShareTarget(attacker, 40, IsWorm, 3)
    end
end

local function CustomOnHaunt(inst, haunter)
    if inst:HasTag("lure") then
        if math.random() < TUNING.HAUNT_CHANCE_ALWAYS then
            inst.sg:GoToState("lure_exit")
            return true
        end
    else
        if inst.components.sleeper ~= nil then -- Wake up, there's a ghost!
            inst.components.sleeper:WakeUp()
        end

        if math.random() <= TUNING.HAUNT_CHANCE_ALWAYS then
            inst.components.hauntable.panic = true
            inst.components.hauntable.panictimer = TUNING.HAUNT_PANIC_TIME_SMALL
            inst.components.hauntable.hauntvalue = TUNING.HAUNT_SMALL
            return true
        end
    end
    return false
end

local cant_target = JoinArrays(UMCommonFns.GHOSTLIKE_TAGS, { "INLIMBO", "noattack", "invisible", "worm", "structure" })
local function TryShockingTargets(inst)
    local x, y, z = inst.Transform:GetWorldPosition()
    local shocking = SpawnPrefab("um_shock_projectile")
    shocking.Transform:SetPosition(x, y, z)
    shocking.attacker = inst
    -- Attack my target first
    if inst.components.combat and inst.components.combat.target and inst.components.combat.target:IsValid() and not table.contains(inst.shock_targets, inst.components.combat.target) then
        shocking:ForceFacePoint(inst.components.combat.target:GetPosition())
        table.insert(inst.shock_targets, inst.components.combat.target)
        return
    end

    -- I've attacked my target, fall back to other entities I haven't attacked yet
    local ents = TheSim:FindEntities(x, y, z, 32, { "_combat" }, cant_target)
    for i, v in ipairs(ents) do
        if v:IsValid() then
            if inst.components.combat.target and inst.components.combat.target:IsValid() then
                shocking:ForceFacePoint(inst.components.combat.target:GetPosition())
            end
            table.insert(inst.shock_targets, v)
            return
        end
    end

    --Fallback to single target
    if inst.components.combat and inst.components.combat.target and inst.components.combat.target:IsValid() then
        shocking:ForceFacePoint(inst.components.combat.target:GetPosition())
        return
    end

    -- Last Fallback
    shocking.Transform:SetRotation(math.random(0, 360))
end


local function TryBeginTimer(inst)
    if not (inst.components.timer:TimerExists("prepare_shock") or inst.shocktargetpoint) then
        inst.components.timer:StartTimer("prepare_shock", math.random(10, 20))
    end
end

local NOTENTCHECK_CANT_TAGS = { "FX", "INLIMBO" }
local function noentcheckfn(pt)
    return not TheWorld.Map:IsPointNearHole(pt) and #TheSim:FindEntities(pt.x, pt.y, pt.z, 1, nil, NOTENTCHECK_CANT_TAGS) == 0
end

local preferred_rotations = { 0, PI / 6, -PI / 6 }
local function TryDetermineShockPoint(inst)
    if inst.sg:HasStateTag("busy") then
        inst.components.timer:StartTimer("prepare_shock",1) -- Try again in a second
        return
    end
    if inst.components.combat and inst.components.combat.target then
        local point = inst.components.combat.target:GetPosition()
        local rot = inst.components.combat.target:GetRotation()
        local offset
        local randmult = math.random() > 0.5 and 1 or -1
        for i, v in ipairs(preferred_rotations) do
            if not offset then
                offset = FindWalkableOffset(point, rot + (randmult) * v, 8, 12, false, true, noentcheckfn, true, true)
            end
        end
        if offset then
            inst.shocktargetpoint = Vector3(point.x + offset.x, 0, point.z + offset.z)
            inst.components.locomotor:SetExternalSpeedMultiplier(inst, "about_to_special_shock", 4)
            inst:DoTaskInTime(3,function(inst) -- Give the worm 3 seconds to make it to it, if they don't then it's probably inaccessible
                inst.components.locomotor:RemoveExternalSpeedMultiplier(inst, "about_to_special_shock")
                if inst.shocktargetpoint then
                    inst.shocktargetpoint = nil
                end
            end)

            local current_tile = TheWorld.Map:GetTileAtPoint(inst.Transform:GetWorldPosition()) 
            if current_tile == WORLD_TILES.UM_FLOODWATER or current_tile == WORLD_TILES.UM_FLOODWATER_GROTTO or current_tile == WORLD_TILES.UM_FLOODWATER_BROILING then
                SpawnPrefab("splash_green").Transform:SetPosition(inst.Transform:GetWorldPosition())
            else
                SpawnPrefab("ground_chunks_breaking").Transform:SetPosition(inst.Transform:GetWorldPosition())
            end
        end
    end
end

local function onsave(inst, data)
    if inst.from_waterhole then
        data.from_waterhole = inst.from_waterhole
    end
end

local function onload(inst, data)
    if data and data.from_waterhole then
        inst.from_waterhole = data.from_waterhole
    end
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddLight()
    inst.entity:AddNetwork()

    MakeCharacterPhysics(inst, 1000, .5)

    inst.Transform:SetFourFaced()

    inst.AnimState:SetBank("shockworm")
    inst.AnimState:SetBuild("shockworm")
    inst.AnimState:PlayAnimation("idle_loop", true)

    inst:AddTag("monster")
    inst:AddTag("hostile")
    inst:AddTag("wet")
    inst:AddTag("worm")
    inst:AddTag("shockworm")
    inst:AddTag("cavedweller")
    inst:AddTag("electricdamageimmune")
    inst:AddTag("lunar_aligned")

    inst.Light:SetRadius(0)
    inst.Light:SetIntensity(2)
    inst.Light:SetFalloff(.5)
    inst.Light:SetColour(1, 1, 0)
    inst.Light:Enable(false)
    inst.Light:EnableClientModulation(true)

    inst._lightframe = net_smallbyte(inst.GUID, "worm._lightframe", "lightdirty")
    inst._islighton = net_bool(inst.GUID, "worm._islighton", "lightdirty")
    inst._lighttask = nil

    inst.displaynamefn = displaynamefn --Handles the changing names.

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        inst:ListenForEvent("lightdirty", OnLightDirty)

        return inst
    end

    if not UM_CONFIG.DEPTHSEELS then
        inst:DoTaskInTime(0, function(inst)
            ReplacePrefab(inst, "worm")
        end)
    end

    inst:AddComponent("health")
    inst.components.health:SetMaxHealth(TUNING.WORM_HEALTH)

    inst:AddComponent("combat")
    inst.components.combat:SetRange(TUNING.WORM_ATTACK_DIST)
    inst.components.combat:SetDefaultDamage(TUNING.WORM_DAMAGE)
    inst.components.combat:SetAttackPeriod(TUNING.WORM_ATTACK_PERIOD)
    inst.components.combat:SetRetargetFunction(GetRandomWithVariance(2, 0.5), retargetfn)
    inst.components.combat:SetKeepTargetFunction(shouldKeepTarget)

    inst:AddComponent("electricattacks")
    inst.components.electricattacks:AddSource(inst)
    inst.UMIsAlly = IsAlly

    inst:AddComponent("sanityaura")
    inst.components.sanityaura.aura = -TUNING.SANITYAURA_SMALL

    inst:AddComponent("locomotor")
    inst.components.locomotor.walkspeed = 4
    inst.components.locomotor:SetSlowMultiplier(1)
    inst.components.locomotor:SetTriggersCreep(false)
    inst.components.locomotor.pathcaps = { ignorecreep = true }

    inst:AddComponent("eater")
    inst.components.eater:SetDiet({ FOODGROUP.OMNI }, { FOODGROUP.OMNI })

    inst:AddComponent("acidinfusible")
    inst.components.acidinfusible:SetFXLevel(1)
    inst.components.acidinfusible:SetMultipliers(TUNING.ACID_INFUSION_MULT.BERSERKER)

    inst:AddComponent("pickable")
    inst.components.pickable.canbepicked = false
    inst.components.pickable.onpickedfn = onpickedfn

    inst:AddComponent("playerprox")
    inst.components.playerprox:SetDist(2, 5)
    inst.components.playerprox:SetOnPlayerNear(playernear)
    inst.components.playerprox:SetOnPlayerFar(playerfar)

    inst:AddComponent("knownlocations")

    inst:AddComponent("inventory")

    inst:AddComponent("inspectable")
    inst.components.inspectable.getstatus = getstatus

    inst:AddComponent("lootdropper")
    inst.components.lootdropper:SetLoot({ "monstermeat", "monstermeat", "monstermeat", "monstermeat", "zaspberry", "moonglass", "moonglass", "moonglass" })

    --Disable this task for worm attacks
    inst.HomeTask = inst:DoPeriodicTask(3, LookForHome)
    inst.lastluretime = 0
    inst:ListenForEvent("attacked", ShockWormOnAttacked)

    AddHauntableCustomReaction(inst, CustomOnHaunt)

    inst.turnonlight = turnonlight
    inst.turnofflight = turnofflight

    inst:SetStateGraph("SGworm")
    inst.sg.mem.noelectrocute = true
    inst:SetBrain(brain)

    inst.OnSave = onsave
    inst.OnLoad = onload

    inst:WatchWorldState("iswinter", function(inst, iswinter)
        if iswinter and inst.from_waterhole then
            inst:Remove()
        end
    end)

    inst.TryShockingTargets = TryShockingTargets
    inst.shock_targets = {}

    inst:AddComponent("timer")


    inst:ListenForEvent("newcombattarget",TryBeginTimer)
    inst:ListenForEvent("timerdone",TryDetermineShockPoint)
    
    return inst
end

local function onruinsrespawn(inst)
    inst.sg:GoToState("lure_enter")
end

return Prefab("shockworm", fn, assets, prefabs)--,
    --RuinsRespawner.Inst("shockworm", onruinsrespawn), RuinsRespawner.WorldGen("shockworm", onruinsrespawn)

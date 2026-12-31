local assets =
{
    Asset("ANIM", "anim/um_rocktentacle.zip"),
}

local spikeassets = {
    Asset("ANIM", "anim/um_rocktentacle_spike.zip"),
}

SetSharedLootTable( 'um_tentacle_rocks',
{
    {'monstermeat',   1.0},
    {'monstermeat',   1.0},
    {'rocks', 1},
    {'rocks', 1},
    {'rocks', 1},
    {'flint', 1},
    {'marble', 1},
    {'um_gemology_geode_tentacle', 0.66},
})

SetSharedLootTable( 'um_tentacle_rocks_statue',
{
    {'rocks', 1},
    {'rocks', 1},
    {'flint', 1},
    {'monstermeat', 0.33},
    {'monstermeat', 0.33},
    {'marble', 0.16}, 	
    {'um_gemology_geode_tentacle', 0.25},
})

local RETARGET_MUST_TAGS = { "_combat", "_health" }
local RETARGET_CANT_TAGS = { "prey", "swampbro","tentacle" }
local function retargetfn(inst)
    if not (inst.components.combat and inst.components.combat.target) then
        return FindEntity(
            inst,
            20,
            function(guy)
                return guy.prefab ~= inst.prefab
                    and guy.entity:IsVisible()
                    and not guy.components.health:IsDead()
                    and (guy.components.combat.target == inst or
                        guy:HasTag("character") or
                        guy:HasTag("monster") or
                        guy:HasTag("animal"))
            end,
            RETARGET_MUST_TAGS,
            RETARGET_CANT_TAGS)
    end
end

local function shouldKeepTarget(inst, target)
    return target ~= nil
        and target:IsValid()
        and target.entity:IsVisible()
        and target.components.health ~= nil
        and not target.components.health:IsDead()
        and target:IsNear(inst, 28)
end

local function OnAttacked(inst, data)
    if data.attacker == nil then
        return
    end

    local current_target = inst.components.combat.target

    if current_target == nil then
        --Don't want to handle initiating attacks here;
        --We only want to handle switching targets.
        if data.attacker:HasTag("swampbro") then
            inst.components.combat:SetTarget(data.attacker)
        end
        return
    elseif current_target == data.attacker then
        --Already targeting our attacker, just update the time
        inst._last_attacker = current_target
        inst._last_attacked_time = GetTime()
        return
    end

    local time = GetTime()
    if inst._last_attacker == current_target and
        inst._last_attacked_time + TUNING.TENTACLE_ATTACK_AGGRO_TIMEOUT >= time then
        --Our target attacked us recently, stay on it!
        return
    end

    --Switch to new target
    inst.components.combat:SetTarget(data.attacker)
    inst._last_attacker = data.attacker
    inst._last_attacked_time = time
end

local function CalcSanityAura(inst, observer)
    return (observer:HasTag("swampbro") and 0) or -- The heck is swampbro
        inst.components.health and -TUNING.SANITYAURA_LARGE or -TUNING.SANITYAURA_MED
end

local function GetWorkAnimation(inst)
    local workable = inst.components.workable
    local maxwork = TUNING.ROCKS_MINE
    local workleft = maxwork and workable.workleft or nil
    return workleft and ((workleft < maxwork / 3 and "_low") or
        (workleft < maxwork * 2 / 3 and "_med") or
        "_full") or "_full"
end


local function TargetWorker(inst,worker)
    if inst.components.combat then
        inst.components.combat:SetTarget(worker)
    end
    inst:RemoveEventCallback("animover",TargetWorker)
end

local function AmbushTarget(inst,worker)
    local tentacle = SpawnPrefab("um_tentacle_rocks")
    tentacle.Transform:SetPosition(inst.Transform:GetWorldPosition())
    tentacle.type = inst.type
    tentacle:ListenForEvent("animover",TargetWorker,worker) -- Wait for animation to finish
    inst:Remove()
end

local function OnWork(inst, worker, workleft)
    if inst.alive then
        AmbushTarget(inst,worker)
    else
        if workleft <= 0 then
            local pt = inst:GetPosition()
            SpawnPrefab("rock_break_fx").Transform:SetPosition(pt.x, pt.y, pt.z)
            inst:Remove()
        else
            inst.AnimState:PlayAnimation("stiff"..inst.type..GetWorkAnimation(inst))
        end
    end
end


local function Statue(inst)
    local statue = SpawnPrefab("um_tentacle_rocks_statue")
    statue.Transform:SetPosition(inst.Transform:GetWorldPosition())
    statue.type = inst.type
    statue.AnimState:PlayAnimation("stiff"..statue.type..GetWorkAnimation(statue))
    statue.alive = true
    statue.Transform:SetRotation(inst.Transform:GetRotation())
    inst:Remove()
end

local function CanSpawnSpikeAt(pos,radius)
    if not radius then radius = 1 end
    for i, v in ipairs(TheSim:FindEntities(pos.x, 0, pos.z, radius + 1.5, nil, { "antlion_sinkhole" }, { "groundspike", "antlion_sinkhole_blocker" })) do
        if v.Physics == nil then
            return false
        end
        local spacing = radius + v:GetPhysicsRadius(0)
        if v:GetDistanceSqToPoint(pos) < spacing * spacing then
            return false
        end
    end
    return true
end

local function DoImpaleAttack(inst,pos)
    local target = inst.components.combat and inst.components.combat.target
    if not target then return end
    if not pos then
        pos = target:GetPosition()
    end
    if CanSpawnSpikeAt(pos,0) then
        local spike = SpawnPrefab("um_tentacle_rocks_spike")
        spike.Transform:SetPosition(pos:Get())
        spike.time = 5
    end
    for count = 1,math.random(3,5) do
        local dtheta = TWOPI / count
        for theta = math.random() * dtheta, TWOPI, dtheta do
            local offset = FindWalkableOffset(pos, theta, 2, 6, false, true,
                function(pt)
                    return CanSpawnSpikeAt(pt,0)
                end,
                false, true)
            if offset ~= nil then
                local spike = SpawnPrefab("um_tentacle_rocks_spike")
                spike.Transform:SetPosition(pos.x + offset.x, 0, pos.z + offset.z)
                spike.time = 5
            end
        end
    end
end

local function DoImpaleSpecial(inst)
    local target = inst.components.combat and inst.components.combat.target
    if not target then return end
    local pos = target:GetPosition()
    if CanSpawnSpikeAt(pos) then
        local spike = SpawnPrefab("um_tentacle_rocks_spike")
        spike.Transform:SetPosition(pos:Get())
        spike.time = 10
    end
    local pos = inst:GetPosition()
    for count = 1,12 do
        local dtheta = TWOPI / count
        for theta = math.random() * dtheta, TWOPI, dtheta do
            local offset = FindWalkableOffset(pos, theta, 2 + math.random() * 2, 6, false, true,
                function(pt)
                    return CanSpawnSpikeAt(pt)
                end,
                false, true)
            if offset ~= nil then
                local spike = SpawnPrefab("um_tentacle_rocks_spike")
                spike.Transform:SetPosition(pos.x + offset.x, 0, pos.z + offset.z)
                spike.time = 10
            end
        end
    end
end

local function TryInPrint(inst)
    if not inst.sg:HasStateTag("busy") and inst.components.combat and inst.components.combat.target then
        inst.sg:GoToState("impale")     
    end
end

local function UpdateRockstate(inst)
    if inst.components.health and (inst.components.health:IsDead() or inst.components.health:GetPercent() < 0.5) then
        inst.rockstate = "broken_"
    else
        inst.rockstate = ""
    end
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddNetwork()
    inst.Transform:SetSixFaced()
    

    MakeObstaclePhysics(inst, 0.5)

    inst.AnimState:SetBank("um_rock_tentacle")
    inst.AnimState:SetBuild("um_rocktentacle")
    --inst.AnimState:PlayAnimation("idle_retreated")
    inst.scrapbook_anim ="stiff1"
    --inst.AnimState:SetScale(-1,1)

    inst:AddTag("monster")
    inst:AddTag("hostile")
    inst:AddTag("WORM_DANGER")
	inst:AddTag("tentacle")
    inst:AddTag("NPCcanaggro")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst._last_attacker = nil
    inst._last_attacked_time = nil

    MakeLargeFreezableCharacter(inst)

    inst:AddComponent("inspectable")

    inst:AddComponent("lootdropper")
    inst.components.lootdropper:SetChanceLootTable('um_tentacle_rocks')

    inst:AddComponent("health")
    inst.components.health:SetMaxHealth(1600)
    inst.components.health:StartRegen(TUNING.BUNNYMAN_HEALTH_REGEN_AMOUNT, TUNING.BUNNYMAN_HEALTH_REGEN_PERIOD)
    
    inst:AddComponent("combat")
    inst.components.combat:SetRange(18,2)
    inst.components.combat:SetDefaultDamage(34)
    inst.components.combat:SetAttackPeriod(3)
    inst.components.combat:SetRetargetFunction(GetRandomWithVariance(1, 0.5), retargetfn)
    inst.components.combat:SetKeepTargetFunction(shouldKeepTarget)
    
    inst.type = math.random(1,3)    
    inst.rockstate = ""
    
    inst:SetStateGraph("SGum_tentacle_rocks")

    inst.Statue = Statue
    inst.DoImpaleAttack = DoImpaleAttack
    inst.DoImpaleSpecial = DoImpaleSpecial
    inst.UpdateRockstate = UpdateRockstate

    inst:AddComponent("um_ripples")
    inst.components.um_ripples.xscale = 1
    inst.components.um_ripples.yscale = 1
    inst.components.um_ripples.zscale = 1

    inst:ListenForEvent("attacked", OnAttacked)


    inst:AddComponent("sanityaura")
    inst.components.sanityaura.aurafn = CalcSanityAura

    inst:AddComponent("timer")
    inst:ListenForEvent("timerdone",TryInPrint)

    return inst
end

local function OnSave(inst)
    local data = {}
    data.type = inst.type
    data.alive = inst.alive and inst.alive or nil
end

local function OnLoad(inst,data)
    inst.type = data and data.type or nil
    inst.alive = data and data.alive or nil
end

local function CheckForEnts(inst)
    local ent = FindEntity(
            inst,
            16,
            function(guy)
                return guy.prefab ~= inst.prefab
                    and guy.entity:IsVisible()
                    and not guy.components.health:IsDead()
                    and (guy.components.combat.target == inst or
                        guy:HasTag("character") or
                        guy:HasTag("monster") or
                        guy:HasTag("animal"))
            end,
            RETARGET_MUST_TAGS,
            RETARGET_CANT_TAGS) -- Copied from retarget, basically the statue checks for targets
    if ent then
        AmbushTarget(inst,ent)
    end
end


local function DoEntityChecks(inst)
    if inst.ent_checks then return end
    inst.ent_checks = inst:DoPeriodicTask(math.random(5,15),CheckForEnts)
end

local function StopEntityChecks(inst)
    if not inst.ent_checks then return end
    inst.ent_checks:Cancel()
    inst.ent_checks = nil
end

local function CheckForEntsWhenLoaded(inst)
    inst:ListenForEvent("entitywake",DoEntityChecks)
    inst:ListenForEvent("entitysleep",StopEntityChecks)
end

local function Init(inst)
    inst.type = (not inst.type) and math.random(1,3) or inst.type -- Trying to figure out a way to set a variable if undefined in as brief a way as possible
    inst.AnimState:PlayAnimation("stiff"..inst.type..GetWorkAnimation(inst))
    inst.alive = (not inst.alive) and (math.random() > 0.8 and true) or inst.alive

    if inst.alive then
        CheckForEntsWhenLoaded(inst)
    end
end

local function fnstatue()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddNetwork()
    inst.Transform:SetTwoFaced()

    MakeObstaclePhysics(inst, 0.5)

    inst.AnimState:SetBank("um_rock_tentacle")
    inst.AnimState:SetBuild("um_rocktentacle")
    --inst.AnimState:PlayAnimation("idle_retreated")
    inst.scrapbook_anim ="stiff1"
    --inst.AnimState:SetScale(-1,1)

    inst:AddTag("WORM_DANGER")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("inspectable")

    inst:AddComponent("lootdropper")
    inst.components.lootdropper:SetChanceLootTable('um_tentacle_rocks_statue')

    inst:AddComponent("workable")
    inst.components.workable:SetWorkAction(ACTIONS.MINE)
    inst.components.workable:SetOnWorkCallback(OnWork)
    inst.components.workable:SetWorkLeft(TUNING.ROCKS_MINE)
    
    inst:DoTaskInTime(0,Init)

    inst:AddComponent("sanityaura")
    inst.components.sanityaura.aurafn = CalcSanityAura

    inst:AddComponent("um_ripples")
    inst.components.um_ripples.xscale = 1
    inst.components.um_ripples.yscale = 1
    inst.components.um_ripples.zscale = 1
    

    return inst
end

local function ReturnToIdle(inst)
    inst.stinging = nil
    inst:RemoveEventCallback("animover",ReturnToIdle)
    inst.AnimState:PlayAnimation("spike"..inst.size.."idle")
end

local function StingAnim(inst)
    inst.AnimState:PlayAnimation("spike"..inst.size.."sting")
    inst:ListenForEvent("animover",ReturnToIdle)
end

local function TryToStingGroundedEnemies(inst)
    if not inst.stinging then
        local x,y,z = inst.Transform:GetWorldPosition()
        local ents = TheSim:FindEntities(x,y,z,1,{"_health","_combat"},{"flying","tentacle"})
        for i,ent in ipairs(ents) do
            if ent:IsValid() and not ent.components.health:IsDead() and not ent.um_hitdelay then
                ent.components.combat:GetAttacked(inst.tentacle and inst.tentacle or nil, 20)
                inst.stinging = true
                ent.um_hitdelay = true
                ent:DoTaskInTime(0.5,function(ent) ent.um_hitdelay = nil end)
            end
        end
        if inst.stinging then
            StingAnim(inst)
        end
    end
end

local function BeginSting(inst)
    inst:RemoveEventCallback("animqueueover",BeginSting)
    TryToStingGroundedEnemies(inst) -- Do it once, then queue to do it more.
    inst.sting_task = inst:DoPeriodicTask(0.1,TryToStingGroundedEnemies)
end

local function RemoveSpikes(inst)
    if not inst.stinging then
        inst.SoundEmitter:PlaySound("turnoftides/creatures/together/spider_moon/break",nil,0.25)
        inst.AnimState:PlayAnimation("spike"..inst.size.."pst")
        inst:ListenForEvent("animover",function(inst) inst:Remove() end)
    else
        inst:DoTaskInTime(2,RemoveSpikes)
    end
end

local function InitSpike(inst)
    if not inst.time then inst.time = 5 end
    inst:DoTaskInTime(inst.time + 2 * math.random(),RemoveSpikes)

    inst.SoundEmitter:PlaySoundWithParams("turnoftides/creatures/together/spider_moon/spike", {intensity= math.random()},0.25)
    inst.size = math.random() > 0.25 and "small_" or "big_"
    inst.components.workable:SetWorkLeft(("small_" and 1 or 3))
    inst.AnimState:PlayAnimation("spike"..inst.size.."pre")
    inst.AnimState:PushAnimation("spike"..inst.size.."idle",false)

    inst:ListenForEvent("animqueueover",BeginSting)
end

local function OnWorkSpike(inst, worker, workleft)
    local pt = inst:GetPosition()
    SpawnPrefab("rock_break_fx").Transform:SetPosition(pt.x, pt.y, pt.z)
    inst:Remove()
end

local function fnspike()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddNetwork()
    inst.Transform:SetTwoFaced()

    --MakeInventoryPhysics(inst, 0.25) 

    inst.AnimState:SetBank("um_rocktentacle_spike")
    inst.AnimState:SetBuild("um_rocktentacle_spike")
    --inst.AnimState:PlayAnimation("idle_retreated")
    --inst.scrapbook_anim ="stiff1"
    --inst.AnimState:SetScale(-1,1)

    --inst:AddTag("WORM_DANGER")
    inst:AddTag("groundspike")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    -- AXE I think it should be a good idea to allow the player to "work" the spikes to remove it. The AOE from the pick/axe may also come into use.
    inst:AddComponent("workable")
    inst.components.workable:SetWorkAction(ACTIONS.MINE)
    inst.components.workable:SetOnWorkCallback(OnWorkSpike)


    inst:AddComponent("um_ripples")
    inst.components.um_ripples.xscale = 0.5
    inst.components.um_ripples.yscale = 0.5
    inst.components.um_ripples.zscale = 0.5

    -- AXE This prefab should be removed if the area is ever unloaded, since doing entity searches would be of no use
    inst.OnEntitySleep = function(inst) inst:Remove() end
    inst.persists = false

    inst:DoTaskInTime(0,InitSpike)
    
    return inst
end

return Prefab("um_tentacle_rocks", fn, assets),
Prefab("um_tentacle_rocks_statue", fnstatue, assets),
Prefab("um_tentacle_rocks_spike",fnspike,spikeassets)
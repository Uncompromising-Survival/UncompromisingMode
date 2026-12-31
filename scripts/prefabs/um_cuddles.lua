local assets =
{
    Asset("ANIM", "anim/cuddles_build.zip"),
}

local brain = require("brains/um_cuddlesbrain")

local sounds =
{
    idle = "dontstarve_DLC001/creatures/vargr/idle",
    howl = "dontstarve_DLC001/creatures/vargr/howl",
    hit = "dontstarve_DLC001/creatures/vargr/hit",
    attack = "dontstarve_DLC001/creatures/vargr/attack",
    death = "dontstarve_DLC001/creatures/vargr/death",
    sleep = "dontstarve_DLC001/creatures/vargr/sleep",
}

local function OnAttacked(inst, data)
    --inst.components.combat:SetTarget(data.attacker)
    --inst.components.combat:ShareTarget(data.attacker, 30, ShareTargetFn, 5)
    local leader_is_player = data.attacker and data.attacker.components.follower ~= nil and 
        data.attacker.components.follower:GetLeader() and leader:HasTag("player") or nil
        
    if TheWorld.components.um_mcrusk_manager and ((data.attacker and data.attacker:HasTag("player")) or leader_is_player) then
        local mcrusk = inst.scale and inst.scale.mcrusk
        if mcrusk then
            TheWorld.components.um_mcrusk_manager.mcrusk_is_mad = true
            mcrusk.SearchForTeleporterAndUse(mcrusk)
            mcrusk.sg:GoToState("taunt_leave")
        else
            TheNet:Announce("I was never here....")
            inst:Remove()
        end 
    end
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddDynamicShadow()
    inst.entity:AddNetwork()

    inst.DynamicShadow:SetSize(2.5, 1.5)

    inst.Transform:SetSixFaced()

    MakeCharacterPhysics(inst, 1000, 1)


    inst:AddTag("warg")
    inst:AddTag("scarytoprey")
    inst:AddTag("houndfriend")
    inst:AddTag("largecreature")


    inst.AnimState:SetBank("warg")
    inst.AnimState:SetBuild("cuddles_build")
    inst.AnimState:PlayAnimation("idle_loop", true)

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst.sounds = sounds
    inst.override_combat_fx_size = "med"

    inst:AddComponent("inspectable")

    inst:AddComponent("leader")

    inst:AddComponent("locomotor")
    inst.components.locomotor.runspeed = TUNING.WARG_RUNSPEED
    inst.components.locomotor:SetShouldRun(false)

    inst:AddComponent("combat")
    inst.components.combat:SetDefaultDamage(TUNING.WARG_DAMAGE)
    inst.components.combat:SetRange(TUNING.WARG_ATTACKRANGE)
    inst.components.combat:SetAttackPeriod(TUNING.WARG_ATTACKPERIOD)

    inst:ListenForEvent("attacked", OnAttacked)

    inst:AddComponent("health")
    inst.components.health:SetMaxHealth(TUNING.MUTATED_WARG_HEALTH)
    inst.components.health:SetMinHealth(10)
    
    inst:AddComponent("sanityaura")
    inst.components.sanityaura.aura = -TUNING.SANITYAURA_LARGE

    inst.components.combat:SetHurtSound("dontstarve_DLC001/creatures/vargr/hit")

    inst:AddComponent("sleeper")
    
    MakeLargeFreezableCharacter(inst)

    inst:SetStateGraph("SGum_cuddles")

    inst:AddComponent("homeseeker")

    inst.persists = false -- The scale will respawn a new McRusk if the world is reloaded.

    inst:SetBrain(brain)
    return inst
end

return Prefab("um_cuddles", fn, assets)

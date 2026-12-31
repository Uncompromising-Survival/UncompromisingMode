require "prefabutil"

local assets =
{
    Asset("ANIM", "anim/um_peertrap.zip"),
}

local function onfinished_normal(inst)
    inst:RemoveComponent("inventoryitem")
    inst:RemoveComponent("mine")
    inst.persists = false
    inst.Physics:SetActive(false)
    inst.AnimState:PushAnimation("used", false)
    inst.SoundEmitter:PlaySound("dontstarve/common/destroy_wood")
    inst:DoTaskInTime(3, inst.Remove)
end

local function SpinDown(inst) 
    if inst.spin_task then
        inst.spin_task:Cancel()
        inst.spin_task = nil
    end
    inst.SoundEmitter:KillSound("spin_loop")
    inst.AnimState:PlayAnimation("spin_pst",false)
    inst.AnimState:PushAnimation("inactive_idle",true)
end

local NO_TAGS_NO_PLAYERS =	{ "bramble_resistant", "INLIMBO", "notarget", "noattack", "flight", "invisible", "wall", "player", "companion" }
local NO_TAGS =				{ "bramble_resistant", "INLIMBO", "notarget", "noattack", "flight", "invisible", "wall", "playerghost" }
local COMBAT_TARGET_TAGS = { "_combat" }

local function DamageNearby(inst)
    inst.spin_count = inst.spin_count - 1
    if inst.spin_count <= 0 then
        SpinDown(inst)       
    end

    local x, y, z = inst.Transform:GetWorldPosition()
    for i, v in ipairs(TheSim:FindEntities(x, y, z, 2, COMBAT_TARGET_TAGS, inst.canhitplayers and NO_TAGS or NO_TAGS_NO_PLAYERS)) do
        if v:IsValid() and v.entity:IsVisible() and v.components.combat ~= nil and v.components.combat:CanBeAttacked() then
            local isally = false
            if not inst.canhitplayers then
                --non-pvp, so don't hit any player followers (unless they are targeting a player!)
                local leader = v.components.follower ~= nil and v.components.follower:GetLeader() or nil
                isally = leader ~= nil and leader:HasTag("player") and
                    not (v.components.combat ~= nil and
                        v.components.combat.target ~= nil and
                        v.components.combat.target:HasTag("player"))
            end
            if not isally then
                inst.spin_count = inst.spin_count - 0.2
                v.components.combat:GetAttacked(inst, TUNING.DSTU.PEERTRAP_DAMAGE)
            end
        end
    end
end

local function OnExplode(inst, target)
    inst.AnimState:PlayAnimation("spin_pre")
    inst.AnimState:PushAnimation("spin_loop",true)
    inst.SoundEmitter:PlaySound("dontstarve/common/trap_teeth_trigger")
        
    inst.spin_task = inst:DoPeriodicTask(0.2,DamageNearby)
    inst.spin_count = 1/0.2 * 10 --- 10 Seconds of activity
    inst.SoundEmitter:PlaySound("moonstorm/creatures/boss/alterguardian2/atk_spin_LP", "spin_loop")

    if inst.components.finiteuses then
        inst.components.finiteuses:Use(1)
    end
end

local function OnReset(inst)
    if inst.components.inventoryitem ~= nil then
        inst.components.inventoryitem.nobounce = true
    end
    if not inst:IsInLimbo() then
        --inst.MiniMapEntity:SetEnabled(true)
    end
    if not inst.AnimState:IsCurrentAnimation("idle") then
        inst.SoundEmitter:PlaySound("dontstarve/common/trap_teeth_reset")
        inst.AnimState:PlayAnimation("reset")
        inst.AnimState:PushAnimation("active_idle", false)
    end
    if inst.spin_task then
        inst.spin_task:Cancel()
        inst.spin_task = nil
        inst.SoundEmitter:KillSound("spin_loop")
    end
end

local function SetSprung(inst)
    if inst.components.inventoryitem ~= nil then
        inst.components.inventoryitem.nobounce = true
    end
    if not inst:IsInLimbo() then
        --inst.MiniMapEntity:SetEnabled(true)
    end
    inst.AnimState:PlayAnimation("inactive_idle")
end

local function SetInactive(inst)
    if inst.components.inventoryitem ~= nil then
        inst.components.inventoryitem.nobounce = false
    end
    --inst.MiniMapEntity:SetEnabled(false)
    if inst.spin_task then
        inst.spin_task:Cancel()
        inst.spin_task = nil
        inst.SoundEmitter:KillSound("spin_loop")
    end
    inst.AnimState:PlayAnimation("drop")
end

local function OnDropped(inst)
    inst.components.mine:Deactivate()
end

local function ondeploy(inst, pt, deployer)
    inst.components.mine:Reset()
    inst.Physics:Stop()
    inst.Physics:Teleport(pt:Get())
end

local function OnHaunt(inst, haunter)
    if inst.components.mine == nil or inst.components.mine.inactive then
        inst.components.hauntable.hauntvalue = TUNING.HAUNT_TINY
        Launch(inst, haunter, TUNING.LAUNCH_SPEED_SMALL)
        return true
    elseif not inst.components.mine.issprung then
        return false
    elseif math.random() <= TUNING.HAUNT_CHANCE_OFTEN then
        inst.components.hauntable.hauntvalue = TUNING.HAUNT_SMALL
        inst.components.mine:Reset()
        return true
    end
    return false
end

local function common_fn(bank, build, isinventoryitem)
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    --inst.entity:AddMiniMapEntity()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)
	inst:SetDeploySmartRadius(DEPLOYSPACING_RADIUS[DEPLOYSPACING.LESS] / 2)

    --inst.MiniMapEntity:SetIcon("trap_teeth.png")

    inst.AnimState:SetBank(bank)
    inst.AnimState:SetBuild(build)
    inst.AnimState:PlayAnimation("drop")

    inst.scrapbook_damage = TUNING.DSTU.PEERTRAP_DAMAGE

    inst:AddTag("trap")

    if isinventoryitem then
        MakeInventoryFloatable(inst)
    end

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("inspectable")

    if isinventoryitem then
        inst:AddComponent("inventoryitem")
        inst.components.inventoryitem:SetOnDroppedFn(OnDropped)
    end

    inst:AddComponent("mine")
    inst.components.mine:SetRadius(TUNING.TRAP_TEETH_RADIUS)
    inst.components.mine:SetAlignment("player")
    inst.components.mine:SetOnExplodeFn(OnExplode)
    inst.components.mine:SetOnResetFn(OnReset)
    inst.components.mine:SetOnSprungFn(SetSprung)
    inst.components.mine:SetOnDeactivateFn(SetInactive)

    inst:AddComponent("finiteuses")
    inst.components.finiteuses:SetMaxUses(TUNING.TRAP_TEETH_USES)
    inst.components.finiteuses:SetUses(TUNING.TRAP_TEETH_USES)
    inst.components.finiteuses:SetOnFinished(onfinished_normal)

    inst:AddComponent("deployable")
    inst.components.deployable.ondeploy = ondeploy
    inst.components.deployable:SetDeploySpacing(DEPLOYSPACING.LESS)

    inst:AddComponent("hauntable")
    inst.components.hauntable:SetOnHauntFn(OnHaunt)

    return inst
end

local function MakeTeethTrapNormal()
    local inst = common_fn("um_peertrap", "um_peertrap", true)

    if not TheWorld.ismastersim then
        return inst
    end

    inst.components.mine:Reset()

    return inst
end

return Prefab("um_peertrap", MakeTeethTrapNormal, assets),
    MakePlacer("um_peertrap_placer", "um_peertrap", "um_peertrap", "active_idle")

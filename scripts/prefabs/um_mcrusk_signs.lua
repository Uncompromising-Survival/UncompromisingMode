require "prefabutil"

local assets =
{
    Asset("ANIM", "anim/um_mcrusk_signs.zip"),
    Asset("MINIMAP_IMAGE", "sign"),
}

local prefabs =
{
    "collapse_small",
}

local function onhammered(inst, worker)
    local loot = inst:HasTag("burnt") and {"charcoal","charcoal"} or {"boards"}
    if inst.components.burnable ~= nil and inst.components.burnable:IsBurning() then
        inst.components.burnable:Extinguish()
    end
    if inst:HasTag("burnt") then inst:RemoveTag("burnt") end -- If we don't do this then the charcoal is instead ash :(
    inst.components.lootdropper:DropLoot(inst:GetPosition(),loot)
    local fx = SpawnPrefab("collapse_small")
    fx.Transform:SetPosition(inst.Transform:GetWorldPosition())
    fx:SetMaterial("wood")
    inst:Remove()
end


local function DecideAnims(inst)
    if not inst.variant then
        inst.variant = math.random(1,3)
    end
    
    local name = tostring(inst.variant)
    if inst:HasTag("burnt") then
        name = name.."_burnt"
    end
    inst.AnimState:PlayAnimation(name)
end


local function onhit(inst, worker) -- This is not called, remove if CupOfTea decides it shall not be workable, rework if decided it should be
    if not inst:HasTag("burnt") then
        local name = tostring(inst.variant)
        inst.AnimState:PlayAnimation(name.."_hit")
        inst.AnimState:PushAnimation(name, false)
    end
end

local function OnBurn(inst)
    inst.components.workable:SetWorkLeft(1)
    inst:AddTag("burnt")
    inst:RemoveComponent("burnable")
    DecideAnims(inst)    
end
    
local function onsave(inst, data)
    if inst:HasTag("burnt") or (inst.components.burnable ~= nil and inst.components.burnable:IsBurning()) then
        data.burnt = true
    end
    data.variant = inst.variant or nil
end

local function onload(inst, data)
    if data ~= nil and data.burnt then
        inst:RemoveComponent("burnable")
        inst.components.workable:SetWorkLeft(1)
    end
    if data and data.variant then
        inst.variant = data.variant
    end
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddNetwork()

    MakeObstaclePhysics(inst, .2)

    inst.AnimState:SetBuild("um_mcrusk_signs")
    inst.AnimState:SetBank("um_mcrusk_signs")

    --inst.MiniMapEntity:SetIcon("um_mcrusk_trophy.tex")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:DoTaskInTime(0,DecideAnims)

    inst:AddComponent("inspectable")
    inst:AddComponent("lootdropper")


    inst:AddComponent("workable")
    inst.components.workable:SetWorkAction(ACTIONS.HAMMER)
    inst.components.workable:SetWorkLeft(4)
    inst.components.workable:SetOnFinishCallback(onhammered)
    inst.components.workable:SetOnWorkCallback(onhit)

    MakeSmallBurnable(inst, nil, nil, true)
    inst.components.burnable:SetOnBurntFn(OnBurn)
    MakeSmallPropagator(inst)
    inst.OnSave = onsave
    inst.OnLoad = onload

    MakeHauntableWork(inst)

    return inst
end

return Prefab("um_mcrusk_signs", fn, assets, prefabs )

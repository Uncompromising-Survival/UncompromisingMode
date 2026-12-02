local assets =
{
    Asset("ANIM", "anim/um_hat_bee_moon.zip"),
    Asset("ATLAS", "images/inventoryimages/widowshead.xml"),
    Asset("IMAGE", "images/inventoryimages/widowshead.tex"),
}

local function SpawnBeeVsOther(inst, data)
    local bee = SpawnPrefab("um_bee_moon")
    bee.Transform:SetPosition(inst.Transform:GetWorldPosition())
    bee.components.combat:SetRetargetFunction(3, nil)
    bee.components.combat:SetKeepTargetFunction(function(bee) return true end)
    bee:AddComponent("follower")
    inst.components.leader:AddFollower(bee)
    bee.components.combat:SuggestTarget(data.target)
    bee:RemoveComponent("lootdropper")
    bee:AddComponent("lootdropper") -- wipe the lootdropper component
    bee:RemoveComponent("workable")
    bee.components.inventoryitem.grabbableoverridetag = nil
    bee.persists = false -- temp minion, no save/load
    bee:AddTag("soulless")
end

local function AttackOther(inst, data)
    if inst.components.leader then
        local bees = inst.components.leader:GetFollowersByTag("bee")
        if #bees < 3 then
            inst.um_hat_bee_moon_count = (inst.um_hat_bee_moon_count or 0) + 1
            if inst.um_hat_bee_moon_count > 3 and data.target and data.target.components.health and data.target.components.health:GetMaxWithPenalty() > 50 then
                inst.um_hat_bee_moon_count = nil
                SpawnBeeVsOther(inst, data)
            end
        end
    end
end

local function onequip(inst, owner)
    owner.AnimState:OverrideSymbol("swap_hat", "um_hat_bee_moon", "swap_hat")

    owner.AnimState:Show("HAT")
    owner.AnimState:Show("HAIR_HAT")
    owner.AnimState:Hide("HAIR_NOHAT")
    owner.AnimState:Hide("HAIR")

    if owner:HasTag("player") then
        owner.AnimState:Hide("HEAD")
        owner.AnimState:Show("HEAD_HAT")
        owner.AnimState:Show("HEAD_HAT_NOHELM")
        owner.AnimState:Hide("HEAD_HAT_HELM")
    end

    local inventory_replica = owner.replica.inventory
    if inventory_replica and inventory_replica.um_insect_eater then inventory_replica.um_insect_eater:set(true) end
    owner:ListenForEvent("onattackother", AttackOther)
end

local function onunequip(inst, owner)
    owner.AnimState:ClearOverrideSymbol("swap_hat")
    owner.AnimState:Hide("HAT")
    owner.AnimState:Hide("HAIR_HAT")
    owner.AnimState:Show("HAIR_NOHAT")
    owner.AnimState:Show("HAIR")

    if owner:HasTag("player") then
        owner.AnimState:Show("HEAD")
        owner.AnimState:Hide("HEAD_HAT")
        owner.AnimState:Hide("HEAD_HAT_NOHELM")
        owner.AnimState:Hide("HEAD_HAT_HELM")
    end

    local inventory_replica = owner.replica.inventory
    if inventory_replica and inventory_replica.um_insect_eater then inventory_replica.um_insect_eater:set(false) end
    owner.um_hat_bee_moon_count = nil
    owner:RemoveEventCallback("onattackother", AttackOther)
end

local function fn()
    local inst = CreateEntity()
    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst.AnimState:SetBank("catcoonhat")
    inst.AnimState:SetBuild("um_hat_bee_moon")
    inst.AnimState:PlayAnimation("anim")

    inst:AddTag("hat")
    inst:AddTag("donotautopick")
    inst:AddTag("show_spoilage")
    inst:AddTag("icebox_valid")

    MakeInventoryFloatable(inst, "small", 0.2, 0.80)

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("inventoryitem")

    inst:AddComponent("inspectable")

    inst:AddComponent("equippable")
    inst.components.equippable.equipslot = EQUIPSLOTS.HEAD
    inst.components.equippable:SetOnEquip(onequip)
    inst.components.equippable:SetOnUnequip(onunequip)
    inst.components.equippable.dapperness = TUNING.CRAZINESS_SMALL

    inst:AddComponent("insulator")
    inst.components.insulator:SetInsulation(TUNING.INSULATION_SMALL)

    inst:AddComponent("perishable")
    inst.components.perishable:SetPerishTime((3 * TUNING.PERISH_TWO_DAY))
    inst.components.perishable:StartPerishing()
    inst.components.perishable.onperishreplacement = "spoiled_food"

    inst:AddComponent("fuel")
    inst.components.fuel.fuelvalue = TUNING.LARGE_FUEL

    MakeHauntableLaunch(inst)
    --------------------------------------------------------------

    return inst
end

return Prefab("um_hat_bee_moon", fn, assets)
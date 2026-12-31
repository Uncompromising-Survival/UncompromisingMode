local assets =
{
    Asset("ANIM", "anim/plaguemask.zip"),
    Asset("ATLAS", "images/inventoryimages/plaguemask.xml"),
    Asset("IMAGE", "images/inventoryimages/plaguemask.tex"),
}

local function onequip(inst, owner)
    local skin_build = inst:GetSkinBuild()
    if skin_build ~= nil then
        owner:PushEvent("equipskinneditem", inst:GetSkinName())
        owner.AnimState:OverrideSymbol("swap_hat", skin_build or "hat_plaguemask", "swap_hat")
    else
        owner.AnimState:OverrideSymbol("swap_hat", "hat_plaguemask", "swap_hat")
    end

    owner.AnimState:Show("HAT")
    owner.AnimState:Hide("HAIR_HAT")
    owner.AnimState:Show("HAIR_NOHAT")
    owner.AnimState:Show("HAIR")
    owner.AnimState:Show("HAIRFRONT")

    if not owner:HasTag("scp049") then
        owner:AddTag("has_gasmask")
        owner:AddTag("hasplaguemask")
        owner:AddTag("tiddlevirusmask")

    end


    inst.components.fueled:StartConsuming()
end

local function onunequip(inst, owner)
    local skin_build = inst:GetSkinBuild()
    if skin_build ~= nil then
        owner:PushEvent("unequipskinneditem", inst:GetSkinName())
    end

    owner.AnimState:ClearOverrideSymbol("swap_hat")
    owner.AnimState:ClearOverrideSymbol("face")
    owner.AnimState:Hide("HAT")

    if not owner:HasTag("scp049") then
        owner:RemoveTag("has_gasmask")
        owner:RemoveTag("hasplaguemask")
        owner:RemoveTag("tiddlevirusmask")
    end

    inst.components.fueled:StopConsuming()
end

local function fn()
    local inst = CreateEntity()
    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst.AnimState:SetBank("gasmaskhat")
    inst.AnimState:SetBuild("hat_plaguemask")
    inst.AnimState:PlayAnimation("anim")

    inst:AddTag("hat")
    inst:AddTag("has_gasmask")
    inst:AddTag("hasplaguemask")
    inst:AddTag("goggles")
    inst:AddTag("donotautopick")
    inst:AddTag("miasmaimmune") -- AXE We really need a common for gas masks now... I think I'll do that after the branch is available for the rest of you to check out.

    inst.Transform:SetScale(1.25, 1.25, 1.25)

    MakeInventoryFloatable(inst, "small")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("inspectable")

    inst:AddComponent("inventoryitem")

    inst:AddComponent("equippable")
    inst.components.equippable.equipslot = EQUIPSLOTS.HEAD
    inst.components.equippable.dapperness = TUNING.DAPPERNESS_LARGE

    inst:AddComponent("fueled")
    inst.components.fueled.fueltype = FUELTYPE.USAGE
    inst.components.fueled:InitializeFuelLevel(TUNING.RAINHAT_PERISHTIME)
    inst.components.fueled:SetDepletedFn(inst.Remove)
    inst.opentop = true

    inst:AddComponent("waterproofer")
    inst.components.waterproofer:SetEffectiveness(TUNING.WATERPROOFNESS_MED)

    inst.components.equippable:SetOnEquip(onequip)
    inst.components.equippable:SetOnUnequip(onunequip)

    MakeHauntableLaunch(inst)
    return inst
end

return Prefab("plaguemask", fn, assets)

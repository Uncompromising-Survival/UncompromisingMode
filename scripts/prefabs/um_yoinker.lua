local assets =
{
    Asset("ANIM", "anim/um_rimelash.zip"),
    Asset("ANIM", "anim/swap_rimelash.zip"),
}

local function onequip(inst, owner)
    local skin_build = inst:GetSkinBuild()
    if skin_build ~= nil then
        owner:PushEvent("equipskinneditem", inst:GetSkinName())
        owner.AnimState:OverrideItemSkinSymbol("swap_object", skin_build, "swap_whip", inst.GUID, "swap_whip")
        owner.AnimState:OverrideItemSkinSymbol("whipline", skin_build, "whipline", inst.GUID, "swap_whip")
    else
        owner.AnimState:OverrideSymbol("swap_object", "swap_rimelash", "swap_whip")
        owner.AnimState:OverrideSymbol("whipline", "swap_rimelash", "whipline")
    end
    owner.AnimState:Show("ARM_carry")
    owner.AnimState:Hide("ARM_normal")
end

local function onunequip(inst, owner)
    owner.AnimState:Hide("ARM_carry")
    owner.AnimState:Show("ARM_normal")
    local skin_build = inst:GetSkinBuild()
    if skin_build ~= nil then
        owner:PushEvent("unequipskinneditem", inst:GetSkinName())
    end
end

local function onattack(inst, attacker, target)
    if target ~= nil and target:IsValid() then
        local sg = target.sg.sg
        local kb_state = sg.states and sg.states["knockback"]
        if kb_state and target:GetDistanceSqToInst(attacker) > 9 then

            -- AXE Similar to HW previously, setting up a dummy prefab behind the ent being knocked to push towards the player.
            local ax, ay, az = attacker.Transform:GetWorldPosition()
            local tx, ty, tz = target.Transform:GetWorldPosition()
            local dx = tx - ax
            local dz = tz - az
            local kb_pos = {} 
            kb_pos.Transform = {}
            kb_pos.Transform.GetWorldPosition = function() return tx + dx, 0, tz + dz end -- AXE Dummy GetWorldPosition so that it returns the necessary x,y,z for the knockback state
            kb_pos.IsValid = function() return true end -- AXE Also checks for a valid knocker, this needs to be true.
            -- AXE In the event that an actual prefab is needed over a dummy one, we just define a dummy prefab somewhere in the mod just as a temporary reference point, and put
            -- a SpawnPrefab here instead of the definition of the kb_pos

            target:PushEvent("knockback", {knocker = kb_pos, radius = 6, strengthmult = 2})
        else

        end
    end
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst.AnimState:SetBank("whip")
    inst.AnimState:SetBuild("um_rimelash")
    inst.AnimState:PlayAnimation("idle")

    inst:AddTag("whip")
    inst:AddTag("donotautopick")
    --weapon (from weapon component) added to pristine state for optimization
    inst:AddTag("weapon")

    MakeInventoryFloatable(inst, "med", nil, 0.9)

    inst.entity:SetPristine()


    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("weapon")
    inst.components.weapon:SetDamage(34)
    inst.components.weapon:SetRange(3)
    inst.components.weapon:SetOnAttack(onattack)

    inst:AddComponent("finiteuses")
    inst.components.finiteuses:SetMaxUses(TUNING.WHIP_USES)
    inst.components.finiteuses:SetUses(TUNING.WHIP_USES)
    inst.components.finiteuses:SetOnFinished(inst.Remove)

    inst:AddComponent("inspectable")

    inst:AddComponent("inventoryitem")

    inst:AddComponent("equippable")
    inst.components.equippable:SetOnEquip(onequip)
    inst.components.equippable:SetOnUnequip(onunequip)

    MakeHauntableLaunch(inst)

    return inst
end

return Prefab("um_yoinker", fn, assets)

local env = env
GLOBAL.setfenv(1, GLOBAL)
-----------------------------------------------------------------
local function CommonClientFunctions(inst)
    inst:AddTag("show_broken_ui")
end

local function OnBroken(inst)
    local equippable, inspectable = inst.components.equippable, inst.components.inspectable
    if equippable then
        if equippable.restrictedtag then
            inst.um_equippable_restrictedtag = equippable.restrictedtag
        end
        equippable.restrictedtag = "brokendown_"..inst.prefab -- This does mean that non-player entities can equip this.
    end
    if inspectable then
        if inspectable.nameoverride then
            inst.um_inspectable_nameoverride = inspectable.nameoverride
        end
        inspectable:SetNameOverride("BROKEN_FORGEDITEM")
    end
    inst:AddTag("broken")
end

local function OnRepaired(inst)
    local equippable, inspectable = inst.components.equippable, inst.components.inspectable
    if equippable then
        equippable.restrictedtag = inst.um_equippable_restrictedtag or nil
        inst.um_equippable_restrictedtag = nil
    end
    if inspectable then
        inspectable:SetNameOverride(inst.um_inspectable_nameoverride or nil)
        inst.um_inspectable_nameoverride = nil
    end
    inst:RemoveTag("broken")
end

local function CommonFunctions(inst, sound, anim)
    inst.OnBroken = OnBroken
    inst.OnRepaired = OnRepaired

    local armor = inst.components.armor
    if armor then
        local _OnBroken = armor.onfinished
        armor:SetOnFinished(function(_inst, ...)
            local owner = _inst.components.inventoryitem and _inst.components.inventoryitem.owner
            if _inst.components.equippable and _inst.components.equippable:IsEquipped() and owner and owner.components.inventory then
                local item = owner.components.inventory:Unequip(_inst.components.equippable.equipslot)
                if item then
                    owner.components.inventory:GiveItem(item, nil, owner:GetPosition())
                end
            end
            _inst:OnBroken()
            return _OnBroken and _OnBroken(_inst, ...)
        end)
        local _OnRepair = armor.onrepair
        armor.onrepair = function(_inst, amount, ...)
            if _inst:HasTag("broken") and amount > 0 then
                _inst:OnRepaired()
            end
            return _OnRepair and _OnRepair(_inst, amount, ...)
        end
        armor:SetKeepOnFinished(true)
    end

    local eater = UM_CONFIG.ARMORREWORK and inst.components.eater
    if eater then
        --local _oneatfn = eater.oneatfn
        eater:SetOnEatFn(function(_inst, food)
            local health = food.components.edible:GetHealth(_inst) * _inst.components.eater.healthabsorption
            local hunger = food.components.edible:GetHunger(_inst) * _inst.components.eater.hungerabsorption

            if health < 0 then
                health = food.components.edible:GetHealth(_inst)
            end

            if hunger < 0 then
                hunger = food.components.edible:GetHunger(_inst)
            end

            local totaltorepair = health + hunger
            if totaltorepair > 0 then _inst.components.armor:Repair(totaltorepair) end

            if not _inst:IsInLimbo() then
                _inst.AnimState:PlayAnimation("eat")
                _inst.AnimState:PushAnimation(anim, true)
            end
            _inst.SoundEmitter:PlaySound(totaltorepair <= 0 and "dontstarve/common/teleportworm/sick_cough" or "terraria1/"..sound.."/eat")
            --if _oneatfn then _oneatfn(_inst, food) end
        end)
    end
end

local function OnVetcurseDirty(inst)
    if inst._vetcurseupgraded:value() then
        inst.spelltype = "UM_SHIELD_BASH"
        inst:AddTag("allow_action_on_impassable")
    else
        inst.spelltype = nil
        inst:RemoveTag("allow_action_on_impassable")
    end
end

local function CantCastOnTarget(inst, doer, pos, target, actioncount)
    return doer.replica.rider and doer.replica.rider:IsRiding() or UMCommonFns.DefaultCantCastOnTarget(inst, doer, pos, target, actioncount)
end

local __weaponused_callback
local function _weaponused_callback(owner, data, ...)
    local weapon = data.weapon
    local usemult = weapon and weapon.prefab == "shieldofterror" and (owner.components.efficientuser and owner.components.efficientuser:GetMultiplier(ACTIONS.ATTACK) or 1) * weapon.components.weapon.attackwearmultipliers:Get()
    local armor = usemult and weapon.components.armor
    if armor then
        armor.conditionlossmultipliers:SetModifier(weapon, usemult, "um_durabilityusage")
    end
    local ret = __weaponused_callback and __weaponused_callback(owner, data, ...)
    if armor and weapon:IsValid() then
        armor.conditionlossmultipliers:RemoveModifier(weapon, "um_durabilityusage")
    end
    return ret
end

local function OnDischarged(inst)
    inst:AddTag("nomagiccast")
end

local function OnCharged(inst)
    inst:RemoveTag("nomagiccast")
    inst.SoundEmitter:PlaySound("terraria1/eyeofterror/charge", nil, .4)
end

local function SpellFn(inst, target, pos, doer)
    doer:PushEvent("um_shield_charge", {targetpos = pos or target and target:GetPosition()})
    UMCommonFns.StartRechargeableCooldown(inst, {cooldown = TUNING.DSTU.SHIELDOFTERROR_COOLDOWN, tags = {"shieldofterror"}})
end

local function CanCastFn(doer, target, pos, inst)
    return not (doer.components.rider and doer.components.rider:IsRiding()) and inst.components.rechargeable:IsCharged()
end

local function ToggleItemVetcurse(inst, toggle)
    if inst._vetcurseupgraded and inst._vetcurseupgraded:value() ~= not toggle then return end
    if toggle then
        inst._vetcurseupgraded:set(true)

        inst.spelltype = "UM_SHIELD_BASH"

        local spellcaster = inst:AddComponent("spellcaster")
        spellcaster:SetSpellFn(SpellFn)
        spellcaster:SetCanCastFn(CanCastFn)
        spellcaster.canuseontargets = true
        spellcaster.canuseondead = true
        spellcaster.canuseonpoint = true
        spellcaster.canuseonpoint_water = true

        --todo: visual stuff?
    else
        inst._vetcurseupgraded:set(false)

        inst.spelltype = nil
        inst:RemoveComponent("spellcaster")
    end
end

local function OnPutInInventory(inst, owner)
    if inst.UMToggleItemVetcurse then inst:UMToggleItemVetcurse(owner:HasTag("vetcurse")) end
end

env.AddPrefabPostInit("shieldofterror", function(inst)
    CommonClientFunctions(inst)
    inst:AddTag("shieldofterror")

    inst._vetcurseupgraded = net_bool(inst.GUID, "shieldofterror.vetcurse", "vetcursedirty")
    inst._vetcurseupgraded:set(false)

    inst:ListenForEvent("vetcursedirty", OnVetcurseDirty)

    inst.um_cantcastontarget = CantCastOnTarget

    if not TheWorld.ismastersim then return end

    if TUNING.DSTU.WATHGRITHR_REWORK.ENABLED and inst.components.weapon then
        if not __weaponused_callback then
            __weaponused_callback = inst._weaponused_callback
        end
        inst._weaponused_callback = _weaponused_callback
    end

    CommonFunctions(inst, "eye_shield", "idle")

    local rechargeable = inst.components.rechargeable or inst:AddComponent("rechargeable")
    rechargeable:SetOnDischargedFn(OnDischarged)
    rechargeable:SetOnChargedFn(OnCharged)

    inst.UMToggleItemVetcurse = ToggleItemVetcurse

    inst:ListenForEvent("onputininventory", OnPutInInventory)
end)

env.AddPrefabPostInit("eyemaskhat", function(inst)
    CommonClientFunctions(inst)
    if not TheWorld.ismastersim then return end
    CommonFunctions(inst, "eyemask", "anim")
end)
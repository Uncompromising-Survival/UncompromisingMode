local assets =
{
    Asset("ANIM", "anim/um_hat_rime.zip"),
}

local function OnPerish(inst)
    local owner = inst.components.inventoryitem.owner
    if owner then
        if owner.components.moisture then
            owner.components.moisture:DoDelta(2 * 4)
        elseif owner.components.inventoryitem then
            owner.components.inventoryitem:AddMoisture(4 * 4)
        end
    else
        local x, y, z = inst.Transform:GetWorldPosition()
        TheWorld.components.farming_manager:AddSoilMoistureAtPoint(x, y, z, 4 * TUNING.ICE_MELT_GROUND_MOISTURE_AMOUNT)

        inst.persists = false
        inst.components.inventoryitem.canbepickedup = false
    end
    inst:Remove()
end

local function TemperatureChange(owner)
	local hat = owner.components.inventory and owner.components.inventory:GetEquippedItem(EQUIPSLOTS.HEAD)
	if hat and owner.components.temperature then
		local temp = owner.components.temperature.current
        -- Axe Adjust the defense threshholds to be between 0.6 and 0.8 instead of 0.4 and 0.75
		local defense = math.clamp(0.85 - 0.01*(temp),0.6,0.8)
		hat.components.armor:InitIndestructible(defense)
	end
end

local function OnEquip(inst, owner)
    owner.AnimState:OverrideSymbol("swap_hat", "um_hat_rime", "swap_hat")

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

	owner:ListenForEvent("temperaturedelta", TemperatureChange)
end

local function OnUnequip(inst, owner)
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
	owner:RemoveEventCallback("temperaturedelta",TemperatureChange)
end

local function fn()
    local inst = CreateEntity()
    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst.AnimState:SetBank("catcoonhat")
    inst.AnimState:SetBuild("um_hat_rime")
    inst.AnimState:PlayAnimation("anim")

    inst:AddTag("hat")
    inst:AddTag("show_spoilage")
    inst:AddTag("icebox_valid")
	inst:AddTag("hide_percentage")

    MakeInventoryFloatable(inst, "small", .2, .8)

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("inspectable")

    inst:AddComponent("inventoryitem")

	local waterproofer = inst:AddComponent("waterproofer")
	waterproofer:SetEffectiveness(TUNING.WATERPROOFNESS_SMALL)

	local armor = inst:AddComponent("armor")
	armor:InitIndestructible(.6)

    local equippable = inst:AddComponent("equippable")
    equippable.equipslot = EQUIPSLOTS.HEAD
    equippable:SetOnEquip(OnEquip)
    equippable:SetOnUnequip(OnUnequip)

    local perishable = inst:AddComponent("perishable")
    perishable:SetPerishTime(TUNING.PERISH_TWO_DAY * 3.5)
    perishable:StartPerishing()
    perishable:SetOnPerishFn(OnPerish)

    local forcecompostable = inst:AddComponent("forcecompostable")
    forcecompostable.green = true

    MakeHauntableLaunch(inst)

    return inst
end

return Prefab("um_hat_rime", fn, assets)
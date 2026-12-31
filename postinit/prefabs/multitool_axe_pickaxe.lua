local env = env
GLOBAL.setfenv(1, GLOBAL)
-----------------------------------------------------------------
local function Working(inst, data)
    if inst and not (inst.um_multitool_axe_pickaxe_aoe or inst:HasTag("equipmentmodel")) then
        local x, y, z = inst.Transform:GetWorldPosition()
        if inst:HasTag("player") then
            inst:ShakeCamera(CAMERASHAKE.SIDE, .25, .02, .25)
        end

		-- AXE Wathom's hone ability allows expanding the size of this AOE work ring based upon adrenaline
		local tool = owner.components.inventory:GetEquippedItem(EQUIPSLOTS.HANDS)
		local ID = owner.FindHoneID and tool and owner.FindHoneID(owner,tool.prefab) -- Ask what it is incase someone changed it
		local scale = 0
    	if ID and owner.hone_amounts[ID] >= owner.hone_tiers[2] then
			scale = owner:HasTag("amped") and 1 or owner.components.adrenaline:GetPercent()
		end

        local ents = TheSim:FindEntities(x, y, z, 4 + 4 * scale, nil, { "INLIMBO", "DIG_workable" }, { "CHOP_workable", "MINE_workable" })
        if data.target ~= nil then
            local ring = SpawnPrefab("groundpoundring_fx")
            x, y, z = data.target.Transform:GetWorldPosition()
            ring.Transform:SetPosition(x, y, z)
            ring.Transform:SetScale(.55, .55, .55)
        end

        inst.um_multitool_axe_pickaxe_aoe = true
        for k, v in ipairs(TheSim:FindEntities(x, y, z, 4, nil, {"INLIMBO", "DIG_workable"}, {"CHOP_workable", "MINE_workable"})) do
            local workaction = v ~= data.target and v.prefab ~= "moonstorm_glass_nub" and v.components.workable and v.components.workable:GetWorkAction()
            if workaction then
                if workaction == ACTIONS.MINE then PlayMiningFX(inst, v) end
                v.components.workable:WorkedBy(inst, 1)
            end
        end
    end
end

local _OnEquip
local function OnEquip(inst, owner, ...)
    inst:ListenForEvent("working", Working, owner)
    return _OnEquip and _OnEquip(inst, owner, ...)
end

local _OnUnequip
local function OnUnequip(inst, owner, ...)
    inst:RemoveEventCallback("working", Working, owner)
    return _OnUnequip and _OnUnequip(inst, owner, ...)
end

env.AddPrefabPostInit("multitool_axe_pickaxe", function(inst)
    if not TheWorld.ismastersim then
        return
    end

    local equippable = inst.components.equippable
    if equippable then
        if not _OnEquip then
            _OnEquip = equippable.onequipfn
        end
        equippable:SetOnEquip(OnEquip)
        if not _OnUnequip then
            _OnUnequip = equippable.onunequipfn
        end
        equippable:SetOnUnequip(OnUnequip)
    end
end)
local bosses = {
    "MINOTAUR",
    "STALKER_ATRIUM",
    "BEARGER",
    "BEEQUEEN",
    "ALTERGUARDIAN_PHASE1",
    "ALTERGUARDIAN_PHASE2",
    "ALTERGUARDIAN_PHASE3",
    "DEERCLOPS",
    "DRAGONFLY",
    "EYEOFTERROR",
    "TWINOFTERROR1",
    "TWINOFTERROR2",
    "SHARKBOI",
    "LORDFRUITFLY",
    "MALBATROSS",
    "MOOSE",
    "DAYWALKER",
    "SPIDERQUEEN",
    "TOADSTOOL",
    "TOADSTOOL_DARK",
    "KLAUS",
    "ANTLION",
    "CRABKING",
    "LEIF",
    "MUTATEDBEARGER",
    "MUTATEDDEERCLOPS",
    "MUTATEDWARG",
    "WORM_BOSS",
    "WAGBOSS_ROBOT",
    "ALTERGUARDIAN_PHASE1_LUNARRIFT",
    "ALTERGUARDIAN_PHASE4_LUNARRIFT",
    "STALKER",
    "VAULT_PILLAR_GUARD",
    "CHARLIE_BOSS",
    "SHROUDEN",
}

for _, v in ipairs(bosses) do
    if v == "ALTERGUARDIAN_PHASE1" then
        TUNING.ALTERGUARDIAN_PHASE1_HEALTH = TUNING.ALTERGUARDIAN_PHASE1_HEALTH * UM_CONFIG.ALTERGUARDIAN_HEALTH
    elseif v == "ALTERGUARDIAN_PHASE2" then
        TUNING.ALTERGUARDIAN_PHASE2_MAXHEALTH = TUNING.ALTERGUARDIAN_PHASE2_MAXHEALTH * UM_CONFIG.ALTERGUARDIAN_HEALTH
        TUNING.ALTERGUARDIAN_PHASE2_STARTHEALTH = TUNING.ALTERGUARDIAN_PHASE2_STARTHEALTH * UM_CONFIG.ALTERGUARDIAN_HEALTH
    elseif v == "ALTERGUARDIAN_PHASE3" then
        TUNING.ALTERGUARDIAN_PHASE3_STARTHEALTH = TUNING.ALTERGUARDIAN_PHASE3_STARTHEALTH * UM_CONFIG.ALTERGUARDIAN_HEALTH
        TUNING.ALTERGUARDIAN_PHASE3_MAXHEALTH = TUNING.ALTERGUARDIAN_PHASE3_MAXHEALTH * UM_CONFIG.ALTERGUARDIAN_HEALTH
    elseif v == "TWINOFTERROR1" then
        TUNING.TWIN1_HEALTH = TUNING.TWIN1_HEALTH * UM_CONFIG.TWINOFTERROR_HEALTH
    elseif v == "TWINOFTERROR2" then
        TUNING.TWIN2_HEALTH = TUNING.TWIN2_HEALTH * UM_CONFIG.TWINOFTERROR_HEALTH
    elseif v == "MUTATEDBEARGER" then
        TUNING.MUTATED_BEARGER_HEALTH = TUNING.MUTATED_BEARGER_HEALTH * UM_CONFIG.MUTATED_BEARGER_HEALTH
    elseif v == "MUTATEDDEERCLOPS" then
        TUNING.MUTATED_DEERCLOPS_HEALTH = TUNING.MUTATED_DEERCLOPS_HEALTH * UM_CONFIG.MUTATED_DEERCLOPS_HEALTH
    elseif v == "MUTATEDWARG" then
        TUNING.MUTATED_WARG_HEALTH = TUNING.MUTATED_WARG_HEALTH * UM_CONFIG.MUTATED_WARG_HEALTH
    elseif v == "ALTERGUARDIAN_PHASE1_LUNARRIFT" then
        TUNING.ALTERGUARDIAN_PHASE1_LUNARRIFT_HEALTH = TUNING.ALTERGUARDIAN_PHASE1_LUNARRIFT_HEALTH * UM_CONFIG.WAGBOSS_ROBOT_HEALTH
    elseif v == "ALTERGUARDIAN_PHASE4_LUNARRIFT" then
        TUNING.ALTERGUARDIAN_PHASE4_LUNARRIFT_HEALTH = TUNING.ALTERGUARDIAN_PHASE4_LUNARRIFT_HEALTH * UM_CONFIG.WAGBOSS_ROBOT_HEALTH
    elseif v == "STALKER" then
        TUNING.STALKER_HEALTH = TUNING.STALKER_HEALTH * UM_CONFIG.STALKER_ATRIUM_HEALTH
    elseif v == "CHARLIE_BOSS" then
        TUNING.CHARLIE_BOSS_HEALTH = TUNING.CHARLIE_BOSS_HEALTH * UM_CONFIG.CHARLIE_BOSS_HEALTH
    elseif v == "SHROUDEN" then
        TUNING.SHROUDEN_HEALTH = TUNING.SHROUDEN_HEALTH * UM_CONFIG.CHARLIE_BOSS_HEALTH
    else
        TUNING[v.."_HEALTH"] = TUNING[v.."_HEALTH"] * UM_CONFIG[v.."_HEALTH"]
    end
end

TUNING.STALKER_ATRIUM_PHASE2_HEALTH = TUNING.STALKER_ATRIUM_PHASE2_HEALTH * UM_CONFIG.STALKER_ATRIUM_HEALTH
local shadowpieces_health = UM_CONFIG.SHADOWPIECES_HEALTH
TUNING.SHADOW_ROOK.HEALTH = {1000 * shadowpieces_health, 4000 * shadowpieces_health, 10000 * shadowpieces_health}
TUNING.SHADOW_KNIGHT.HEALTH = {900 * shadowpieces_health, 2700 * shadowpieces_health, 8100 * shadowpieces_health}
TUNING.SHADOW_BISHOP.HEALTH = {800 * shadowpieces_health, 2500 * shadowpieces_health, 7500 * shadowpieces_health}

local function BossMultiplier(inst)
    local name = inst.prefab:upper()
    local m = UM_CONFIG[name.."_HEALTH"]

    if not m then
        if name == "ALTERGUARDIAN_PHASE1" or name == "ALTERGUARDIAN_PHASE2" or name == "ALTERGUARDIAN_PHASE3" then
            m = UM_CONFIG.ALTERGUARDIAN_HEALTH
        elseif name == "ALTERGUARDIAN_PHASE1_LUNARRIFT" or name == "ALTERGUARDIAN_PHASE4_LUNARRIFT" then
            m = UM_CONFIG.WAGBOSS_ROBOT_HEALTH
        elseif name == "STALKER" then
            m = UM_CONFIG.STALKER_ATRIUM_HEALTH
        elseif name == "TWINOFTERROR1" or name == "TWINOFTERROR2" then
            m = UM_CONFIG.TWINOFTERROR_HEALTH
        elseif name == "MUTATEDBEARGER" then
            m = UM_CONFIG.MUTATED_BEARGER_HEALTH
        elseif name == "MUTATEDDEERCLOPS" then
            m = UM_CONFIG.MUTATED_DEERCLOPS_HEALTH
        elseif name == "MUTATEDWARG" then
            m = UM_CONFIG.MUTATED_WARG_HEALTH
        elseif name == "SHROUDEN" then
            m = UM_CONFIG.CHARLIE_BOSS_HEALTH
        end
    end

    return m or 1
end

local spookyskeletons_bosses = {
    stalker = true,
    stalker_atrium = true,
    stalker_forest = true,
}

local spookyskeletons_items = {
    fossil_piece = true,
    shadowheart = true,
}

local unique_loot = { 
    "fruitflyfruit",
    "um_cookpot_wagstaff_lever",
    "um_cookpot_wagstaff_lever2",
}

local function MultiplyLoot(inst, mult)
    local lootdropper = inst.components.lootdropper
    if not lootdropper or mult == 1 then return end

    local _GenerateLoot = lootdropper.GenerateLoot
    lootdropper.GenerateLoot = function(self, ...)
        local base = _GenerateLoot(self, ...)
        local final = {}

        for _, prefab in ipairs(base) do
            table.insert(final, prefab)

            local multiply = true

            if spookyskeletons_bosses[inst.prefab] and spookyskeletons_items[prefab] then
                multiply = false
            end

            if table.contains(unique_loot, prefab) then
                multiply = false
            end

            if multiply then
                local whole = math.floor(mult - 1)
                local frac = (mult - 1) % 1

                for i = 1, whole do
                    table.insert(final, prefab)
                end

                if frac > 0 and math.random() < frac then
                    table.insert(final, prefab)
                end
            end
        end

        return final
    end
end

local function Duplicator(inst, n)
    local m = 1 + ((n or 1) - 1) / 2
    if m <= 1 then return end
    MultiplyLoot(inst, m)
end

local function ExtraRoll(mult)
    local whole = math.floor(mult - 1)
    local frac = (mult - 1) % 1

    return whole + ((frac > 0 and math.random() < frac) and 1 or 0)
end

local function ExtraChestFX(chest)
    local x, y, z = chest.Transform:GetWorldPosition()

    if chest.SoundEmitter ~= nil then
        chest.SoundEmitter:PlaySound("dontstarve/common/ghost_spawn")
    end

    local fx = SpawnPrefab("statue_transition_2")
    if fx ~= nil then
        fx.Transform:SetPosition(x, y, z)
        fx.Transform:SetScale(1, 2, 1)
    end

    fx = SpawnPrefab("statue_transition")
    if fx ~= nil then
        fx.Transform:SetPosition(x, y, z)
        fx.Transform:SetScale(1, 1.5, 1)
    end
end

local function OverflowChest(mainchest)
    if mainchest.overflow ~= nil and mainchest.overflow:IsValid() and mainchest.overflow.components.container ~= nil then
        return mainchest.overflow
    end

    local x, y, z = mainchest.Transform:GetWorldPosition()
    local chest = SpawnPrefab("minotaurchest")

    if chest ~= nil then
        chest.Transform:SetPosition(x + 2.5, 0, z)

        chest.multiplication_done = true
        mainchest.overflow = chest

        ExtraChestFX(chest)
    end

    return chest
end

local function FillChest(mainchest, item)
    if item == nil then
        return
    end

    if mainchest.components.container:GiveItem(item) then
        return
    end

    local overflow = OverflowChest(mainchest)

    if overflow ~= nil and overflow.components.container ~= nil and overflow.components.container:GiveItem(item) then
        return
    end

    local x, y, z = mainchest.Transform:GetWorldPosition()
    item.Transform:SetPosition(x, y, z)
end

local function RollSameSlot(prefab)
    for _, slot in ipairs(MinotaurChestLoot) do
        if table.contains(slot.item, prefab) then
            local item = SpawnPrefab(slot.item[math.random(#slot.item)])

            if item ~= nil then
                if type(slot.count) == "table" and item.components.stackable ~= nil then
                    item.components.stackable:SetStackSize(math.random(slot.count[1], slot.count[2]))
                end

                EnchantMinotaurLoot(item)
            end

            return item
        end
    end

    return nil
end

AddPrefabPostInit("minotaurchest", function(inst)
    if not TheWorld.ismastersim then return end

    local _OnSave = inst.OnSave
    inst.OnSave = function(inst, data)
        if _OnSave ~= nil then
            _OnSave(inst, data)
        end

        data.multiplication_done = inst.multiplication_done
    end

    local _OnLoad = inst.OnLoad
    inst.OnLoad = function(inst, data)
        if _OnLoad ~= nil then
            _OnLoad(inst, data)
        end

        if data ~= nil and data.multiplication_done then
            inst.multiplication_done = true
        end
    end

    inst:DoTaskInTime(0, function()
        if inst.components.container == nil then
            return
        end

        if inst.multiplication_done then
            return
        end

        inst.multiplication_done = true

        local n = UM_CONFIG.MINOTAUR_HEALTH or 1
        local mult = 1 + (n - 1) / 2

        if mult <= 1 then
            return
        end

        local items = inst.components.container:FindItems(function(item)
            return item.prefab ~= "atrium_key"
        end)

        for _, item in ipairs(items) do
            local extra = ExtraRoll(mult)

            for i = 1, extra do
                local copy = RollSameSlot(item.prefab)

                if copy ~= nil then
                    FillChest(inst, copy)
                end
            end
        end
    end)
end)

AddComponentPostInit("klaussackloot", function(self)
    local _GetLoot = self.GetLoot
    function self:GetLoot(...)
        local loot = _GetLoot(self, ...)

        local n = UM_CONFIG.KLAUS_HEALTH or 1
        local mult = 1 + (n - 1) / 2

        if mult <= 1 then
            return loot
        end

        local final = {}

        for presents, bundle_items in ipairs(loot) do
            table.insert(final, bundle_items)

            local extra = ExtraRoll(mult)

            for i = 1, extra do
                local reroll = _GetLoot(self, ...)

                if reroll[presents] ~= nil then
                    table.insert(final, reroll[presents])
                end
            end
        end

        return final
    end
end)

AddPrefabPostInit("sharkboi", function(inst)
    if not TheWorld.ismastersim then return end

    local _GiveReward = inst.GiveReward
    inst.GiveReward = function(inst, target, ...)
        local reward = inst.pendingreward
        local sketchgiven = inst.sketchgiven
        _GiveReward(inst, target, ...)

        local n = UM_CONFIG.SHARKBOI_HEALTH or 1
        local mult = 1 + (n - 1) / 2

        if reward == nil or mult <= 1 then
            return
        end

        local stock = inst.stock

        for i = 1, ExtraRoll(mult) do
            inst.pendingreward = reward
            inst.sketchgiven = sketchgiven
            _GiveReward(inst, target, ...)
        end

        inst.stock = stock
    end
end)

for _, bossname in ipairs(bosses) do
    AddPrefabPostInit(string.lower(bossname), function(inst)
        if not TheWorld.ismastersim then return end
        inst:DoTaskInTime(0, Duplicator, BossMultiplier(inst))
    end)
end

local shadowpieces = {
    "shadow_knight",
    "shadow_rook",
    "shadow_bishop",
}

local function MultiplyShadowLoot(inst, mult)
    local lootdropper = inst.components.lootdropper
    if not lootdropper or mult == 1 then return end

    local _lootsetupfn = lootdropper.lootsetupfn or function() end
    lootdropper:SetLootSetupFn(function(lootdropper)
        _lootsetupfn(lootdropper)

        local base_loot = lootdropper.loot or {}
        local final_loot = {}

        for _, prefab in ipairs(base_loot) do
            table.insert(final_loot, prefab)

            local whole = math.floor(mult - 1)
            local frac = (mult - 1) % 1

            for i = 1, whole do
                table.insert(final_loot, prefab)
            end

            if frac > 0 and math.random() < frac then
                table.insert(final_loot, prefab)
            end
        end

        lootdropper.loot = final_loot
    end)
end

local function MultiplyBeargerShedder(inst, config)
    inst:DoTaskInTime(0, function()
        if inst.components.shedder == nil then return end
        if inst._bosslootmult_shedder_patched then return end
        inst._bosslootmult_shedder_patched = true

        local old_DoSingleShed = inst.components.shedder.DoSingleShed
        inst.components.shedder.DoSingleShed = function(self, ...)
            old_DoSingleShed(self, ...)

            local n = UM_CONFIG[config] or 1
            local mult = 1 + (n - 1) / 2
            local extra = ExtraRoll(mult)

            for i = 1, extra do
                old_DoSingleShed(self, ...)
            end
        end
    end)
end

local function MultiplyWormBossBodyLoot(inst)
    if not TheWorld.ismastersim then return end

    inst:DoTaskInTime(0, function()
        if inst.components.lootdropper == nil then return end
        if inst._bosslootmult_wormbody_patched then return end
        inst._bosslootmult_wormbody_patched = true

        local old_FlingItem = inst.components.lootdropper.FlingItem

        inst.components.lootdropper.FlingItem = function(self, item, ...)
            old_FlingItem(self, item, ...)

            if item == nil or item.prefab == "lucky_goldnugget" then
                return
            end

            local n = UM_CONFIG.WORM_BOSS_HEALTH or 1
            local mult = 1 + (n - 1) / 2
            local extra = ExtraRoll(mult)

            for i = 1, extra do
                local copy = SpawnPrefab(item.prefab)
                if copy ~= nil then
                    old_FlingItem(self, copy, ...)
                end
            end
        end
    end)
end

AddPrefabPostInit("worm_boss_segment", MultiplyWormBossBodyLoot)
AddPrefabPostInit("worm_boss", MultiplyWormBossBodyLoot)

local function MultiplyExtraShroomSkins(inst, config)
    local n = UM_CONFIG[config] or 1
    local mult = 1 + (n - 1) / 2
    local extra = ExtraRoll(mult)

    if extra <= 0 then
        return
    end

    local player = inst:GetNearestPlayer()

    for i = 1, extra do
        LaunchAt(SpawnPrefab("shroom_skin"), inst, player, 1, 4, 2)
    end
end

local function PatchThresholds(prefab, config)
    AddPrefabPostInit(prefab, function(inst)
        if not TheWorld.ismastersim then return end

        inst:ListenForEvent("roar", function(inst)
            inst:DoTaskInTime(0, function()
                if inst.components.health == nil or inst.components.health:IsDead() then
                    return
                end

                local phase = inst.phase or 1

                if inst.MultiplyLastPhase == phase then
                    return
                end

                inst.MultiplyLastPhase = phase

                if phase >= 2 then
                    MultiplyExtraShroomSkins(inst, config)
                end
            end)
        end)
    end)
end

PatchThresholds("toadstool", "TOADSTOOL_HEALTH")
PatchThresholds("toadstool_dark", "TOADSTOOL_DARK_HEALTH")

local DRAGONFLY_HEALTH_MULT = UM_CONFIG.DRAGONFLY_HEALTH or 1

AddPrefabPostInit("dragonfly", function(inst)
    if not TheWorld.ismastersim then return end

    inst:DoTaskInTime(0, function(_inst)
        local stunnable = _inst.components.stunnable
        if stunnable then
            stunnable.stun_threshold = TUNING.DRAGONFLY_STUN * DRAGONFLY_HEALTH_MULT
        end

        local damagetracker = _inst.components.damagetracker
        if damagetracker then
            damagetracker.damage_threshold = TUNING.DRAGONFLY_BREAKOFF_DAMAGE * DRAGONFLY_HEALTH_MULT
            local _damage_threshold_fn = damagetracker.damage_threshold_fn
            damagetracker.damage_threshold_fn = function(__inst, ...)
                if _damage_threshold_fn then _damage_threshold_fn(__inst, ...) end

                local extra = ExtraRoll(1 + (DRAGONFLY_HEALTH_MULT - 1) / 2)

                if extra <= 0 then return end

                local player = __inst:GetNearestPlayer()

                for i = 1, extra do
                    LaunchAt(SpawnPrefab("dragon_scales"), __inst, player, 1, 3, 1.5)
                end
            end
        end
    end)
end)

for _, prefab in ipairs(shadowpieces) do
    AddPrefabPostInit(prefab, function(inst)
        if not TheWorld.ismastersim then return end
        inst:DoTaskInTime(0, function()
            local n = UM_CONFIG.SHADOWPIECES_HEALTH
            local m = 1 + (n - 1) / 2
            if m <= 1 then return end
            MultiplyShadowLoot(inst, m)
        end)
    end)
end

AddPrefabPostInit("alterguardian_phase3dead", function(inst)
    if not TheWorld.ismastersim then return end
    inst:DoTaskInTime(0, Duplicator, UM_CONFIG.ALTERGUARDIAN_HEALTH)
end)

AddPrefabPostInit("daywalker_pillar", function(inst)
    if not TheWorld.ismastersim then return end
    inst:DoTaskInTime(0, Duplicator, UM_CONFIG.DAYWALKER_HEALTH)
end)

AddPrefabPostInit("malbatross", function(inst)
    if not TheWorld.ismastersim then return end

    inst:DoTaskInTime(0, function()
        local old_spawnfeather = inst.spawnfeather
        if old_spawnfeather == nil then return end

        inst.spawnfeather = function(inst, time)
            old_spawnfeather(inst, time)

            local n = UM_CONFIG.MALBATROSS_HEALTH or 1
            local mult = 1 + (n - 1) / 2
            local extra = ExtraRoll(mult)

            for i = 1, extra do
                old_spawnfeather(inst, time)
            end
        end
    end)
end)

AddPrefabPostInit("bearger", function(inst)
    if not TheWorld.ismastersim then return end
    MultiplyBeargerShedder(inst, "BEARGER_HEALTH")
end)

AddPrefabPostInit("mutatedbearger", function(inst)
    if not TheWorld.ismastersim then return end
    MultiplyBeargerShedder(inst, "MUTATED_BEARGER_HEALTH")
end)

AddPrefabPostInit("leif_sparse", function(inst)
    if not TheWorld.ismastersim then return end
    inst:DoTaskInTime(0, Duplicator, UM_CONFIG.LEIF_HEALTH)
end)

AddPrefabPostInit("daywalker2", function(inst)
    if not TheWorld.ismastersim then return end
    inst:DoTaskInTime(0, Duplicator, UM_CONFIG.DAYWALKER_HEALTH)
end)

AddPrefabPostInit("stalker_forest", function(inst)
    if not TheWorld.ismastersim then return end
    inst:DoTaskInTime(0, Duplicator, UM_CONFIG.STALKER_ATRIUM_HEALTH)
end)

AddPrefabPostInit("moonmaw_dragonfly", function(inst)
    if not TheWorld.ismastersim then return end
    inst:DoTaskInTime(0, Duplicator, UM_CONFIG.MOONMAW_DRAGONFLY_HEALTH)
end)

AddPrefabPostInit("mock_dragonfly", function(inst)
    if not TheWorld.ismastersim then return end
    inst:DoTaskInTime(0, Duplicator, UM_CONFIG.MOCK_DRAGONFLY_HEALTH)
end)

AddPrefabPostInit("hoodedwidow", function(inst)
    if not TheWorld.ismastersim then return end
    inst:DoTaskInTime(0, Duplicator, UM_CONFIG.HOODEDWIDOW_HEALTH)
end)

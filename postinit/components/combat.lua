local env = env
GLOBAL.setfenv(1, GLOBAL)

--[[local SpDamageUtil = require("components/spdamageutil")

local function HasSkill(inst, name)
    return inst.components.skilltreeupdater and inst.components.skilltreeupdater:IsActivated(name)
end]]

env.AddComponentPostInit("combat", function(self)
	local _GetAttacked_Internal = self.GetAttacked_Internal
	function self:GetAttacked_Internal(attacker, damage, weapon, stimuli, spdamage, from_doattack, ...)
        if UM_CONFIG.BUTTERFLY_TWEAKS == "unique" and from_doattack and self.inst.UMSlipAway and self.inst:UMSlipAway({attacker = attacker, weapon = weapon, stimuli = stimuli}) then
            return true
        end

        if self.inst:HasTag("take_extra_spdamage") and attacker and not attacker:HasTag("player") and attacker.components.health and attacker.components.combat then
            --type check to not crash mods that pass spdamage as something other than actual spdamage.
            if spdamage and type(spdamage) == "table" and spdamage.planar then
                spdamage.planar = spdamage.planar + 10
            else
                spdamage = {planar = 10}
            end
        end

        local feather_frock = self.inst.components.inventory and self.inst.components.inventory:GetEquippedItem(EQUIPSLOTS.BODY)
        if feather_frock and feather_frock:HasTag("um_feather_frock") then
            if damage - feather_frock.frock_damage_reduction <= 0 then
                damage = 1
            else
                damage = damage - feather_frock.frock_damage_reduction
            end
        end

        if self.inst:HasTag("wathom_really_spooking_me") then
            damage = damage * 1.5
        end

        if stimuli and stimuli == "fire" and self.inst.components.health and self.inst.components.health:GetFireDamageScale() then
            damage = damage * self.inst.components.health:GetFireDamageScale()
        end

        if self.inst and self.inst:HasTag("wathom") and self.inst.AmpDamageTakenModifier and damage and (not self.inst.components.rider or not self.inst.components.rider:IsRiding()) and UM_CONFIG.WATHOM_ARMORDAMAGE then
            -- Take extra damage
            -- if HasSkill(self.inst,"ancient_terror_3") and self.inst:HasTag("amped") and not self.inst:HasTag("deathamp") then
            -- damage = damage * self.inst.AmpDamageTakenModifier*0.5
            -- self.inst.components.adrenaline:DoDelta(-damage/3)
            -- else
            damage = damage * self.inst.AmpDamageTakenModifier
            --end
        elseif self.inst and self.inst.components.upgrademoduleowner and damage and (not self.inst.components.rider or not self.inst.components.rider:IsRiding()) and TUNING.DSTU.WXLESS then
            -- Hardy circuit flat damage reduction
            local small_absorb_table = { 0, 2, 4, 5.5, 7, 8, 9, 9.5, 10 }
            local big_absorb_table = { 0, 5, 9, 12, 15 }
            local small_modules = self.inst.components.upgrademoduleowner:GetModuleTypeCount('maxhealth') or 0
            local big_modules = self.inst.components.upgrademoduleowner:GetModuleTypeCount('maxhealth2') or 0
            if small_modules > 8 then small_modules = 8 end
            if big_modules > 4 then big_modules = 4 end
            local hpmodulereduct = small_absorb_table[small_modules + 1] + big_absorb_table[big_modules + 1]
            if self.inst._cherriftchips and self.inst._cherriftchips > 0 then
                hpmodulereduct = hpmodulereduct + self.inst._cherriftchips * 1.5
            end
            if damage > 5 then
                damage = damage - hpmodulereduct
                if damage < 5 then damage = 5 end
            end
        elseif self.inst ~= nil and attacker ~= nil and attacker:HasTag("wathom") and UM_CONFIG.WATHOM_MAX_DMG then
            if damage > 600 then damage = 600 end
            --elseif self.inst ~= nil and (self.inst.prefab == "bernie_active" or self.inst.prefab == "bernie_big") and attacker ~= nil and attacker:HasTag("shadow") and UM_CONFIG.BERNIE_BUFFS then
            --damage = damage * 0.2
            --return _GetAttacked(self, attacker, damage, weapon, stimuli, ...)
        elseif self.inst:HasTag("ratwhisperer") and attacker and attacker.prefab == "catcoon" and self.inst.components.health then
            self.inst.components.health:DoDelta(-10, false, attacker.prefab)
        end

        local tool = self.inst.components.inventory and self.inst.components.inventory:GetEquippedItem(EQUIPSLOTS.HANDS)
        local gem_enchantable_tool = tool and tool.components.gem_enchantable
        local furious = gem_enchantable_tool and gem_enchantable_tool:GetEnchantmentTier("um_gemologypurplegem1")
        if furious then
            self.inst:DoTaskInTime(0, function(inst)
                self.inst:AddDebuff("buff_furious"..furious, "buff_furious"..furious)
            end)
            UMGemologyFns.DamageGem("purplegem1", tool, TUNING.DSTU.GEM_USES[furious])
        end
        if self.inst:HasTag("agony_gas") then
            damage = damage * (self.inst:HasTag("EPIC") and 1.25 or 1.5)
        end

        local gem_enchantable_weapon = weapon and weapon.components.gem_enchantable
        local citrine = gem_enchantable_weapon and gem_enchantable_weapon:GetEnchantmentTier("um_gemologyorangegem2")
        if citrine and citrine > 1 then
            if not self.inst.um_marked_for_hoarding then
                self.inst.um_marked_for_hoarding = attacker
            end
        elseif self.inst.um_marked_for_hoarding then
            self.inst.um_marked_for_hoarding = nil
        end

        local damageredirecttarget = self.redirectdamagefn and self.redirectdamagefn(self.inst, attacker, damage, weapon, stimuli, spdamage)
        if UM_CONFIG.BEEFALO_NERF and damageredirecttarget and damageredirecttarget.components.rideable then
            local redirect_combat = damageredirecttarget.components.combat
            if redirect_combat then
                redirect_combat:GetAttacked_Internal(attacker, damage, weapon, stimuli, spdamage, from_doattack, ...)
                damage, stimuli = damage / 2, "beefalo_half_damage" -- added new stimuli to prevent Stackoverflow
            end
        end

        return _GetAttacked_Internal(self, attacker, damage, weapon, stimuli, spdamage, from_doattack, ...)
	end

    -- Peerless jade effect, if there is an existing damage multiplier, increase it by some amount more
    local _CalcDamage = self.CalcDamage
    function self:CalcDamage(target, weapon, multiplier, ...)
        local gem_enchantable = weapon and weapon.components.gem_enchantable
        local peerless = gem_enchantable and gem_enchantable:GetEnchantmentTier("um_gemologypalegem1")
        if peerless then
            local basemultiplier = self.damagemultiplier
            local externaldamagemultipliers = self.externaldamagemultipliers
            local damagetypemult = 1
            local bonus = self.damagebonus --not affected by multipliers
            local mount = nil
            --local spdamage

            local mult = (basemultiplier or 1)
                * externaldamagemultipliers:Get()
                * damagetypemult
                * (multiplier or 1)
                * (self.customdamagemultfn ~= nil and self.customdamagemultfn(self.inst, target, weapon, multiplier, mount) or 1)
                + (bonus or 0)                     -- temporarily calculate our damage bonuses to see what it would be.

            if peerless and mult and mult > 1 then -- There must be an existing multiplier... not just 0.1, wendy's negative multiplier is not helped.
                multiplier = (multiplier or 1) * (1 + .1 * peerless)
            end
        end
        local ret = {_CalcDamage(self, target, weapon, multiplier, ...)}
        if weapon then
            UMGemologyFns.GetEnchantsAndDoFn(weapon, "onadjustdamage", function(enchant, tier, gemfn, _self, _attacker, _target)
                ret[1] = gemfn(_self, ret[1], _attacker, _target, tier, 3)
            end, self.inst, target)
        end
        return unpack(ret)
    end

    local AREAATTACK_MUST_TAGS = {"_combat"}
    local AREA_EXCLUDE_TAGS = {"INLIMBO", "notarget", "noattack", "flight", "invisible"}
    function self:UMSetAreaDamage(range, excludetags, coneangle, circleradius, areahitconecheck, areahitcheck)
        self.um_areahit = range ~= nil or nil
        self.um_areahitrange = range
        self.um_areahitexcludetags = excludetags and JoinArrays(excludetags, AREA_EXCLUDE_TAGS) or nil
        self.um_areahitconeangle = coneangle
        self.um_areahitcircleradius = circleradius
        self.um_areahitconecheck = areahitconecheck
        self.um_areahitcheck = areahitcheck
    end

    function self:UMDoAreaAttack(targ, weapon, projectile, stimuli, instancemult, instrangeoverride, instpos, ...)
        if self.um_areahit and not self.um_ignoreareahit then
            self.ignorehitrange = true
            self.um_ignoreareahit = true
            local radius = FunctionOrValue(self.um_areahitrange, self)
            local circleradius = self.um_areahitcircleradius and FunctionOrValue(self.um_areahitcircleradius, self)
            local x, y, z = self.inst.Transform:GetWorldPosition()
            for i, ent in ipairs(TheSim:FindEntities(x, y, z, radius + 3, AREAATTACK_MUST_TAGS, self.um_areahitexcludetags or AREA_EXCLUDE_TAGS)) do
                local ent_radius = ent ~= self.inst and ent:IsValid() and not (ent.components.health and ent.components.health:IsDead()) and self:CanTarget(ent) and ent:GetPhysicsRadius(0) or nil
                local range = ent_radius and radius + ent_radius
                if range and self.inst:GetDistanceSqToInst(ent) <= range * range and (self.um_areahitconecheck and not self.um_areahitconecheck(ent, self.inst)
                    or self.inst:IsEntityInFrontConeSlice(ent, self.um_areahitconeangle or 160, nil, circleradius and circleradius + ent_radius or nil))
                    and (not self.um_areahitcheck or self.um_areahitcheck(ent, self.inst)) then
                    self:DoAttack(ent, weapon, projectile, stimuli, instancemult, instrangeoverride, instpos, ...)
                end
            end
            self.um_ignoreareahit = nil
            self.ignorehitrange = nil
            return true
        end
    end

    local _DoAttack = self.DoAttack
    function self:DoAttack(targ, weapon, projectile, stimuli, instancemult, instrangeoverride, instpos, ...)
        if self:UMDoAreaAttack(targ, weapon, projectile, stimuli, instancemult, instrangeoverride, instpos, ...) then return end
        local sliptarget = UM_CONFIG.BUTTERFLY_TWEAKS == "unique" and (targ or self.target)
        if sliptarget and sliptarget.UMSlipAway then
            if instrangeoverride then self.temprange = instrangeoverride end
            if instpos then self.temppos = instpos end
            if weapon == nil then weapon = self:GetWeapon() end
            if stimuli == nil then
                local weapon_cmp = weapon and weapon.components.weapon
                if weapon_cmp then
                    if weapon_cmp.overridestimulifn then
                        stimuli = weapon_cmp.overridestimulifn(weapon, self.inst, targ)
                    end
                    if stimuli == nil and weapon_cmp.stimuli == "electric" then
                        stimuli = "electric"
                    end
                end
                if stimuli == nil and self.inst.components.electricattacks then
                    stimuli = "electric"
                end
            end
            local slipaway = self:CanHitTarget(sliptarget, weapon) and sliptarget:UMSlipAway({attacker = self.inst, weapon = weapon, stimuli = stimuli})
            self:ClearAttackTemps()
            if slipaway then return end
        end
        return _DoAttack(self, targ, weapon, projectile, stimuli, instancemult, instrangeoverride, instpos, ...)
    end

    --[[ Vanilla SetLastTarget accesses self.inst.components.combat, but if the entity was already removed (e.g. a dead bunnyman whose losetargetcallback fires late idk how but ive had this happen more than once), that field is nil and causes a crash, guarding it here since we can't patch vanilla directly]]--
    local _SetLastTarget = self.SetLastTarget
    function self:SetLastTarget(target)
        if not (self.inst and self.inst:IsValid()) then return end
        return _SetLastTarget(self, target)
    end
end)
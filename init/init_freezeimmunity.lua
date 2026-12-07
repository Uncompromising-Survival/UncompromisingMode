local env = env
GLOBAL.setfenv(1, GLOBAL)
-----------------------------------------------------------------
local staffcommon = require("prefabs/staff_common")

-- How much time will the mob have immunity.
local NORMAL_IMMUNITY = 5
local EPIC_IMMUNITY = 10

-- How much more time will the mob have immunity, per stack.
local NORMAL_BUILDUP = 1
local EPIC_BUILDUP = 2

-- How much time until the mob loses a buildup stack.
local BUILDUP_FADE = 120

local function AreYouEpic(inst)
    return inst:HasTag("epic")
end

local function AreYouPlayer(inst)
    return inst:HasTag("player")
end

-- Defines which imunnity the mob will have.
local function WhichImmunity(inst)
    return AreYouEpic(inst) and EPIC_IMMUNITY or NORMAL_IMMUNITY
end

-- Defines which buildup stack the mob will have.
local function Stacks(inst)
    return AreYouEpic(inst) and EPIC_BUILDUP or NORMAL_BUILDUP
end

-- Checks if immunity should be ignored.
local function IgnoreFreezeImmunity(inst)
    return inst.um_ignorefreezeimmunity
end

-- Blocks freezing if immunity is active.
local function DontFreeze(inst)
    return inst.um_freezeimmunity and GetTime() < inst.um_freezeimmunity and not IgnoreFreezeImmunity(inst)
end

-- Defines the fading of buildup stacks overtime.
local function FinalFade(inst)
    if not inst.um_freezestacks or inst.um_freezestacks <= 0 then
        inst.um_freezestacks = 0
        return
    end

    if not inst.um_thawedout then return end

    local accounted = GetTime() - inst.um_thawedout
    if accounted < BUILDUP_FADE then return end

    local rectified = math.floor(accounted / BUILDUP_FADE)
    if rectified <= 0 then return end

    inst.um_freezestacks = math.max(0, inst.um_freezestacks - rectified)
    inst.um_thawedout = inst.um_thawedout + (rectified * BUILDUP_FADE)
end

-- Calculates current amount of immunity.
local function CurrentImmunity(inst)
    if AreYouPlayer(inst) then return WhichImmunity(inst) end

    FinalFade(inst)

    local stacks = inst.um_freezestacks or 0
    return WhichImmunity(inst) + (stacks * Stacks(inst))
end

-- Increases buildup stacks after a freeze cycle.
local function IncreaseBuildup(inst)
    if AreYouPlayer(inst) then return end

    FinalFade(inst)
    inst.um_freezestacks = (inst.um_freezestacks or 0) + 1
end

-- Applies immunity when unfreezing.
local function ApplyFreezeImmunity(inst)
    local duration = CurrentImmunity(inst)
    inst.um_freezeimmunity = GetTime() + duration
    inst.um_thawedout = GetTime()
    IncreaseBuildup(inst)
end

env.AddComponentPostInit("freezable", function(self)
    local _AddColdness = self.AddColdness
    function self:AddColdness(...)
        if DontFreeze(self.inst) then return end
        return _AddColdness(self, ...)
    end

    local _Unfreeze = self.Unfreeze
    function self:Unfreeze(...)
        local WasFrozen = self:IsFrozen()
        local ret = _Unfreeze(self, ...)
        if WasFrozen and not self:IsFrozen() then ApplyFreezeImmunity(self.inst) end
        return ret
    end

    local _OnSave = self.OnSave
    function self:OnSave(...)
        local data = _OnSave(self, ...) or {}

        if self.inst.um_freezestacks and self.inst.um_freezestacks > 0 then
            data.um_freezestacks = self.inst.um_freezestacks
        end

        if self.inst.um_thawedout then
            data.um_thawedout = GetTime() - self.inst.um_thawedout
        end

        if self.inst.um_freezeimmunity then
            local remaining = self.inst.um_freezeimmunity - GetTime()
            if remaining > 0 then
                data.um_freezeimmunity = remaining
            end
        end

        return data
    end

    local _OnLoad = self.OnLoad
    function self:OnLoad(data, ...)
        local ret = _OnLoad(self, data, ...)

        if not data then return end

        self.inst.um_freezestacks = data.um_freezestacks or 0

        if data.um_thawedout then
            self.inst.um_thawedout = GetTime() - data.um_thawedout
        else
            self.inst.um_thawedout = nil
        end

        if data.um_freezeimmunity and data.um_freezeimmunity > 0 then
            self.inst.um_freezeimmunity = GetTime() + data.um_freezeimmunity
        else
            self.inst.um_freezeimmunity = nil
        end

        return ret
    end
end)

-- Makes some cool weapons bypass the new immunity.
local _blue = staffcommon.fns.blue
staffcommon.fns.blue = function(inst, notinit, ...)
    local ret = _blue(inst, notinit, ...)
    inst:DoTaskInTime(0, function()
        local weapon = inst.components.weapon
        if inst:HasTag("icestaff") and weapon then
            local _OnAttack = weapon.onattack
            weapon:SetOnAttack(function(_inst, attacker, target, ...)
                if target:IsValid() then target.um_ignorefreezeimmunity = true end
                local _ret = _OnAttack and _OnAttack(_inst, attacker, target, ...)
                if target:IsValid() then target.um_ignorefreezeimmunity = nil end
                return _ret
            end)
        end
    end)
    return ret
end

--[[local function FreezeImmunityBypass(prefab)
    env.AddPrefabPostInit(prefab, function(inst)
        if not TheWorld.ismastersim then return end
        inst:DoTaskInTime(0, function()
            local weapon = inst.components.weapon
            if weapon then
                local _OnAttack = weapon.onattack
                weapon:SetOnAttack(function(_inst, attacker, target, ...)
                    if target:IsValid() then target.um_ignorefreezeimmunity = true end
                    local ret = _OnAttack and _OnAttack(_inst, attacker, target, ...)
                    if target:IsValid() then target.um_ignorefreezeimmunity = nil end
                    return ret
                end)
            end
        end)
    end)
end


-- List of cool weapons that bypass immunity.
local CoolStuff = {}

for _, prefab in ipairs(CoolStuff) do
    FreezeImmunityBypass(prefab)
end]]
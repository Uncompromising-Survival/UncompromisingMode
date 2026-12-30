local env = env
GLOBAL.setfenv(1, GLOBAL)
-----------------------------------------------------------------
env.AddComponentPostInit("wateryprotection", function(self)
    local _ApplyProtectionToEntity = self.ApplyProtectionToEntity
    function self:ApplyProtectionToEntity(ent, noextinguish, ...)
        local ret = _ApplyProtectionToEntity(self, ent, noextinguish, ...)
        if ent.UMOnWashAway then ent:UMOnWashAway(true) end
        return ret
    end
end)

local UMUpvalueHacker = require("tools/um_upvaluehacker")
env.AddSimPostInit(function()
    local COMPONENT_ACTIONS = UMUpvalueHacker.GetUpvalue(EntityScript.CollectActions, "COMPONENT_ACTIONS")
    if COMPONENT_ACTIONS then
        local POINT, EQUIPPED = COMPONENT_ACTIONS.POINT, COMPONENT_ACTIONS.EQUIPPED
        if POINT then
            local _POINT_wateryprotection_fn = POINT["wateryprotection"]
            if _POINT_wateryprotection_fn then
                POINT["wateryprotection"] = function(inst, doer, pos, actions, right, target, ...)
                    if inst:HasTag("um_deployswater") then return end
                    return _POINT_wateryprotection_fn(inst, doer, pos, actions, right, target, ...)
                end
            end
        end
        if EQUIPPED then
            local _EQUIPPED_wateryprotection_fn = EQUIPPED["wateryprotection"]
            if _EQUIPPED_wateryprotection_fn then
                EQUIPPED["wateryprotection"] = function(inst, doer, target, actions, right, ...)
                    if inst:HasTag("um_deployswater") then return end
                    return _EQUIPPED_wateryprotection_fn(inst, doer, target, actions, right, ...)
                end
            end
        end
    end
end)
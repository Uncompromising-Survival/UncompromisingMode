local env = env
GLOBAL.setfenv(1, GLOBAL)
-----------------------------------------------------------------
local cant_thicket = JoinArrays(UMCommonFns.GHOSTLIKE_TAGS, {"smallcreature", "bird", "bat"})
local function ThicketCheck(inst)
    if inst.components.health and not inst.components.health:IsDead()
        and not inst:HasAnyTag(cant_thicket) then
        local x, y, z = inst.Transform:GetWorldPosition()
        for i, v in ipairs(TheSim:FindEntities(x, y, z, 1.5, nil, nil, {"briar_plants"})) do
            if v.um_thicketnear then
                v:um_thicketnear(inst)
            end
        end
    end
end

env.AddComponentPostInit("locomotor", function(self)
    local _OnUpdate = self.OnUpdate
    function self:OnUpdate(dt, arrive_check_only, ...)
        ThicketCheck(self.inst)
        return _OnUpdate(self, dt, arrive_check_only, ...)
    end
end)
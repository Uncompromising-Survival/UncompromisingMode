local function OnLandedDirty(inst)
    local self = inst.replica.um_ripples
    if not self then return end
    if self._is_landed:value() then
        self:OnLandedClient()
    else
        self:OnNoLongerLandedClient()
    end
end

local function UpdateRipples(inst)
    local self = inst.replica.um_ripples
    if not self then return end
    self:UpdateRippleFXTransform()
end

local Ripples = Class(function(self, inst)
    self.inst = inst

    self.xscale = net_string(inst.GUID, "um_ripples.xscale")
    self.yscale = net_string(inst.GUID, "um_ripples.yscale")
    self.zscale = net_string(inst.GUID, "um_ripples.zscale")
    self.vert_offset = net_string(inst.GUID, "um_ripples.vert_offset")
    self.bob_percent = net_string(inst.GUID, "um_ripples.bob_percent")
    self.size = net_string(inst.GUID, "um_ripples.size")
    self.should_parent_effect = net_bool(inst.GUID, "um_ripples.should_parent_effect")
    self._is_landed = net_bool(inst.GUID, "um_ripples._is_landed", "landeddirty")
    self.update_ripples = net_event(inst.GUID, "um_ripples.update_ripples")

    if not TheNet:IsDedicated() then
        self.inst:ListenForEvent("landeddirty", OnLandedDirty)
        self.inst:ListenForEvent("um_ripples.update_ripples", UpdateRipples)
    end

    self.showing_effect = false
end)

function Ripples:UpdateRippleFXTransform()
    local front_fx, back_fx = self.front_fx, self.back_fx
    local xscale, yscale, zscale = self.xscale and self.xscale:value() and tonumber(self.xscale:value()), self.yscale and self.yscale:value() and tonumber(self.yscale:value()), self.zscale and self.zscale:value() and tonumber(self.zscale:value())
    if front_fx then
        front_fx.Transform:SetScale(xscale, yscale, zscale)
    end
    if back_fx then
        back_fx.Transform:SetScale(xscale, yscale, zscale)
    end
    local vert_offset = self.vert_offset and self.vert_offset:value() and tonumber(self.vert_offset:value())
    if vert_offset then
        if front_fx then
            front_fx.Transform:SetPosition(0, vert_offset, 0)
        end
        if back_fx then
            back_fx.Transform:SetPosition(0, vert_offset, 0)
        end
    end
end

function Ripples:IsLanded(islanded)
    self._is_landed:set(islanded)
end

function Ripples:SetIsObstacle(bool)
    self.is_obstable = bool ~= false
end

--small/med/large
function Ripples:SetSize(size)
    self.size = size
end

function Ripples:SetVerticalOffset(offset)
    self.vert_offset:set(offset)
    self.update_ripples:push()
end

function Ripples:SetXScale(scale)
    self.xscale:set(scale)
    self.update_ripples:push()
end

function Ripples:SetYScale(scale)
    self.yscale:set(scale)
    self.update_ripples:push()
end

function Ripples:SetZScale(scale)
    self.zscale:set(scale)
    self.update_ripples:push()
end

function Ripples:AttachEffect(effect)
    if self.should_parent_effect and self.should_parent_effect:value() then
        effect.entity:SetParent(self.inst.entity)
        effect.Transform:SetPosition(0, self.vert_offset and self.vert_offset:value() and tonumber(self.vert_offset:value()) or 0, 0)
    else
        local my_x, my_y, my_z = self.inst.Transform:GetWorldPosition()
        effect.Transform:SetPosition(my_x, my_y + (self.vert_offset and self.vert_offset:value() and tonumber(self.vert_offset:value()) or 0), my_z)
    end

    effect.Transform:SetScale(self.xscale and self.xscale:value(), self.yscale and self.yscale:value(), self.zscale and self.zscale:value())
end

function Ripples:IsFloating()
    return self.showing_effect
end

function Ripples:OnLandedClient()
    self.showing_effect = true
    if self.front_fx == nil then
        self.front_fx = SpawnPrefab("float_fx_front")
        self:AttachEffect(self.front_fx)
        self.front_fx.AnimState:PlayAnimation("idle_front_"..(self.size and self.size:value() or "small"), true)
    end

    if self.back_fx == nil then
        self.back_fx = SpawnPrefab("float_fx_back")
        self:AttachEffect(self.back_fx)
        self.back_fx.AnimState:PlayAnimation("idle_back_"..(self.size and self.size:value() or "small"), true)
    end

    self.inst.AnimState:SetFloatParams(-.05, 1, self.bob_percent and self.bob_percent:value() and tonumber(self.bob_percent:value()) or 0)
end

function Ripples:OnNoLongerLandedClient()
    self.showing_effect = false
    self.inst.AnimState:SetFloatParams(0, 0, 0)

    if self.front_fx ~= nil and self.front_fx:IsValid() then
        self.front_fx:Remove()
        self.front_fx = nil
    end
    if self.back_fx ~= nil and self.back_fx:IsValid() then
        self.back_fx:Remove()
        self.back_fx = nil
    end
end

return Ripples
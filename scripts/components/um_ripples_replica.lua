require("util/pool")

local function OnLandedDirty(inst)
    local self = inst.replica.um_ripples
    if not self then return end
    if self._is_landed:value() then
        self:OnLandedClient()
    else
        self:OnNoLongerLandedClient()
    end
end

local function OnErodeTimeDirty(inst)
    local self = inst.replica.um_ripples
    if not self then return end
    self._eroding = true
    local erode_time = self._erode_time:value()
    if self.front_fx then
        ErodeAway(self.front_fx, erode_time)
    end
    if self.back_fx then
        ErodeAway(self.back_fx, erode_time)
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
    self._is_landed = net_bool(inst.GUID, "um_ripples._is_landed", "landeddirty")
    self._erode_time = net_float(inst.GUID, "um_ripples._erode_time", "erodetimedirty")
    self.update_ripples = net_event(inst.GUID, "um_ripples.update_ripples")

    if not TheNet:IsDedicated() then
        self.inst:ListenForEvent("landeddirty", OnLandedDirty)
        self.inst:ListenForEvent("erodetimedirty", OnErodeTimeDirty)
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

function Ripples:OnRemoveEntity()
    if not self._eroding then
        self:RecycleFloatFx()
    end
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
    effect.entity:SetParent(self.inst.entity)
    effect.Transform:SetPosition(0, self.vert_offset and self.vert_offset:value() and tonumber(self.vert_offset:value()) or 0, 0)
    effect.Transform:SetScale(self.xscale and self.xscale:value() and tonumber(self.xscale:value()) or 1, self.yscale and self.yscale:value() and tonumber(self.yscale:value()) or 1, self.zscale and self.zscale:value() and tonumber(self.zscale:value()) or 1)
end

function Ripples:IsFloating()
    return self.showing_effect
end

function Ripples:OnLandedClient()
    self.showing_effect = true
    if self.front_fx == nil then
        self.front_fx = Ripples.sSpawnPooledFloatFxFront()
        self:AttachEffect(self.front_fx)
        self.front_fx.AnimState:PlayAnimation("idle_front_"..(self.size and self.size:value() or "small"), true)
    end

    if self.back_fx == nil then
        self.back_fx = Ripples.sSpawnPooledFloatFxBack()
        self:AttachEffect(self.back_fx)
        self.back_fx.AnimState:PlayAnimation("idle_back_"..(self.size and self.size:value() or "small"), true)
    end

    self.inst.AnimState:SetFloatParams(-.05, 1, self.bob_percent and self.bob_percent:value() and tonumber(self.bob_percent:value()) or 0)
end

function Ripples:Erode(erode_time)
    self._erode_time:set(erode_time)
end

function Ripples:OnNoLongerLandedClient()
    self.showing_effect = false
    self.inst.AnimState:SetFloatParams(0, 0, 0)

    if not self._eroding then
        self:RecycleFloatFx()
    else
        if self.front_fx then
            if self.front_fx:IsValid() then
                self.front_fx:Remove()
            end
            self.front_fx = nil
        end
        if self.back_fx then
            if self.back_fx:IsValid() then
                self.back_fx:Remove()
            end
            self.back_fx = nil
        end
    end
end

function Ripples:RecycleFloatFx()
    if self.front_fx then
        if self.front_fx:IsValid() then
            Ripples.sRecycleFloatFx(self.front_fx)
        end
        self.front_fx = nil
    end
    if self.back_fx then
        if self.back_fx:IsValid() then
            Ripples.sRecycleFloatFx(self.back_fx)
        end
        self.back_fx = nil
    end
end

--------------------------------------------------------------------------
--Using EntityPool instead of ClientSleepableEntityPool.
--Server FX should sleep when pooled or off-screen.
--Client FX should sleep when pooled.

local _frontpool, _backpool

local function _create_floatfxfront()
    local fx = SpawnPrefab("float_fx_front")
    if TheNet:GetIsClient() then
        fx.entity:AddClientSleepable() --need to sleep when pooled
    end
    return fx
end

local function _create_floatfxback()
    local fx = SpawnPrefab("float_fx_back")
    if TheNet:GetIsClient() then
        fx.entity:AddClientSleepable() --need to sleep when pooled
    end
    return fx
end

local function _floatfx_getfn(fx)
    fx.Transform:SetScale(1, 1, 1)
end

Ripples.sSpawnPooledFloatFxFront = function()
    if _frontpool == nil then
        _frontpool = EntityPool(
            _create_floatfxfront,
            nil, --restartfn
            _floatfx_getfn
        )
    end
    return _frontpool:Get()
end

Ripples.sSpawnPooledFloatFxBack = function()
    if _backpool == nil then
        _backpool = EntityPool(
            _create_floatfxback,
            nil, --restartfn
            _floatfx_getfn
        )
    end
    return _backpool:Get()
end

Ripples.sRecycleFloatFx = function(fx)
    if fx.prefab == "float_fx_front" then
        _frontpool:Recycle(fx)
    elseif fx.prefab == "float_fx_back" then
        _backpool:Recycle(fx)
    else
        fx:Remove()
    end
end

--------------------------------------------------------------------------

return Ripples
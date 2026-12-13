local env = env
GLOBAL.setfenv(1, GLOBAL)
-----------------------------------------------------------------
env.AddComponentPostInit("boatmagnet", function(self)
    local _CalcMaxVelocity = self.CalcMaxVelocity
    function self:CalcMaxVelocity(...)
        if not self.boat or not self.beacon
            or not self.beacon.components.boatmagnetbeacon
            or self.beacon.components.boatmagnetbeacon:IsTurnedOff()
            or not self:GetFollowTarget() then
            return 0
        end

        local MAX_DISTANCE = TUNING.BOAT.BOAT_MAGNET.MAX_DISTANCE
        TUNING.BOAT.BOAT_MAGNET.MAX_DISTANCE = 48
        local ret = _CalcMaxVelocity(self, ...)
        TUNING.BOAT.BOAT_MAGNET.MAX_DISTANCE = MAX_DISTANCE
        return ret
    end
end)
--------------------------------------------------------------------------
-- *** WARNING ***
--  This brain is also used by warglet, which uses SGhound
--------------------------------------------------------------------------

require "behaviours/chaseandattack"
require "behaviours/leash"
require "behaviours/wander"
require "behaviours/faceentity"
local BrainCommon = require("brains/braincommon")

local MAX_FOLLOW_DIST = 12
local MAX_WANDER_DIST = 25
local START_FACE_DIST = MAX_FOLLOW_DIST
local KEEP_FACE_DIST = MAX_FOLLOW_DIST
local LEASH_RETURN_DIST = 8
local LEASH_MAX_DIST = 16

local function GetFaceTargetFn(inst)
    local target = FindClosestPlayerToInst(inst, START_FACE_DIST, true)
    return target ~= nil and not target:HasTag("notarget") and target or nil
end

local function GetFaceTargetNearestPlayerFn(inst)
	local x, y, z = inst.Transform:GetWorldPosition()
	return FindClosestPlayerInRange(x, y, z, START_FACE_DIST, true)
end

local function KeepFaceTargetNearestPlayerFn(inst, target)
    return GetFaceTargetNearestPlayerFn(inst) == target
end

local function GetHome(inst)
    return inst.components.homeseeker ~= nil and inst.components.homeseeker.home or nil
end

local function GetHomeLocation(inst)
    local home = GetHome(inst)
    return home ~= nil and home:GetPosition() or nil
end

local Um_cuddlesBrain = Class(Brain, function(self, inst)
    Brain._ctor(self, inst)
    --self.reanimatetime = nil
    --self.petrifytime = nil
end)


--------------------------------------------------------------------------

function Um_cuddlesBrain:OnStart()
    local root = PriorityNode(
    {
		BrainCommon.PanicTrigger(self.inst),
        BrainCommon.ElectricFencePanicTrigger(self.inst),
        ChaseAndAttack(self.inst),
        Leash(self.inst, GetHomeLocation, LEASH_MAX_DIST, LEASH_RETURN_DIST),
        FaceEntity(self.inst, GetFaceTargetNearestPlayerFn, KeepFaceTargetNearestPlayerFn),
        Wander(self.inst, GetHomeLocation, MAX_WANDER_DIST),

    }, .25)

    self.bt = BT(self.inst, root)
end

return Um_cuddlesBrain

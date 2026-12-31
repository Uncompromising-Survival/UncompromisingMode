local easing = require("easing")
require("stategraphs/commonstates")

-- AXE Again, modifying Bearger Arc attack
local ARC = 45 * DEGREES --degrees to each side
local AOE_RANGE_PADDING = 3
local AOE_TARGET_MUSTHAVE_TAGS = { "_combat" }
local AOE_TARGET_CANT_TAGS = { "INLIMBO", "flight", "invisible", "notarget", "noattack","tentacle" }
local MAX_SIDE_TOSS_STR = 0.8
local COMBO_ARC_OFFSET = 0.5

local function DoArcAttack(inst, dist, radius, heavymult, mult, forcelanded)
	inst.components.combat.ignorehitrange = true
	local x, y, z = inst.Transform:GetWorldPosition()
	local rot = inst.Transform:GetRotation() * DEGREES
	local x0, z0
	if dist ~= 0 then
		if dist > 0 and ((mult ~= nil and mult > 1) or (heavymult ~= nil and heavymult > 1)) then
			x0, z0 = x, z
		end
		x = x + dist * math.cos(rot)
		z = z - dist * math.sin(rot)
	end
    SpawnPrefab("groundpound_fx").Transform:SetPosition(x + 4 * math.cos(rot),0,z - 4 * math.sin(rot)) -- Nice little FX to pair it with
    local pos = Vector3(x + 4 * math.cos(rot),0,z - 4 * math.sin(rot))
    inst.DoImpaleAttack(inst,pos)
    for i, v in ipairs(TheSim:FindEntities(x, y, z, radius + AOE_RANGE_PADDING, AOE_TARGET_MUSTHAVE_TAGS, AOE_TARGET_CANT_TAGS)) do
		if v:IsValid() and not v:IsInLimbo() and not (v.components.health ~= nil and v.components.health:IsDead()) then
			local range = radius + v:GetPhysicsRadius(0)
			local x1, y1, z1 = v.Transform:GetWorldPosition()
			local dx = x1 - x
			local dz = z1 - z
			local distsq = dx * dx + dz * dz
			if distsq > 0 and distsq < range * range and
				DiffAngleRad(rot, math.atan2(-dz, dx)) < ARC and
				inst.components.combat:CanTarget(v)
			then
				inst.components.combat:DoAttack(v)
				if mult ~= nil then
					local strengthmult = (v.components.inventory ~= nil and v.components.inventory:ArmorHasTag("heavyarmor") or v:HasTag("heavybody")) and heavymult or mult
					if strengthmult > MAX_SIDE_TOSS_STR and x0 ~= nil then
						--Don't toss as far to the side for frontal attacks
						dx = x1 - x0
						dz = z1 - z0
						if dx ~= 0 or dz ~= 0 then
							local rot1 = math.atan2(-dz, dx) + PI
							local k = math.max(0, math.cos(math.min(PI, DiffAngleRad(rot1, rot) * 2)))
							strengthmult = MAX_SIDE_TOSS_STR + (strengthmult - MAX_SIDE_TOSS_STR) * k * k
						end
					end
					v:PushEvent("knockback", { knocker = inst, radius = radius + dist, strengthmult = strengthmult, forcelanded = forcelanded })
				end
			end
		end
	end
	inst.components.combat.ignorehitrange = false
end

local events=
{
	EventHandler("attacked", function(inst, data)
		if inst.components.health and not inst.components.health:IsDead() then
			if CommonHandlers.TryElectrocuteOnAttacked(inst, data) then
				return
			elseif not inst.sg:HasAnyStateTag("hit", "attack") then
                inst.sg:GoToState("hit")
			end
		end
	end),
    CommonHandlers.OnFreeze(),
	--CommonHandlers.OnElectrocute(),
    --[[EventHandler("newcombattarget", function(inst,data)
        if inst.components.health and not inst.components.health:IsDead() and inst.sg:HasStateTag("statue") then
            inst.sg:GoToState("animate")
        end
    end),]]
    EventHandler("losttarget", function(inst,data)
        if inst.components.health and not inst.components.health:IsDead() then
            inst.components.combat:TryRetarget() --AXE give it one more go before leaving.
            if inst.components.combat.target == nil then
                inst.sg:GoToState("stiffen")
            end
        end
    end),
    EventHandler("death", function(inst,data)
        inst.sg:GoToState("death")
    end),
    EventHandler("freeze", function(inst,data)
        if inst.components.health and not inst.components.health:IsDead() then
            inst.sg:GoToState("frozen")
        end
    end),
}

local function OnEntitySleep(inst)
    inst.SoundEmitter:KillSound("tentacle")
end

local function OnEntityWake(inst)
    if inst.sg.mem.rumblesoundstate then --don't nil check, can be false
        if not inst.SoundEmitter:PlayingSound("tentacle") then
            inst.SoundEmitter:PlaySound("dontstarve/tentacle/tentacle_rumble_LP", "tentacle")
        end
        inst.SoundEmitter:SetParameter("tentacle", "state", inst.sg.mem.rumblesoundstate)
    end
end

local function StartRumbleSound(inst, state)
    if inst.sg.mem.rumblesoundstate ~= state then
        if inst.sg.mem.rumblesoundstate == nil then
            inst:ListenForEvent("entitysleep", OnEntitySleep)
            inst:ListenForEvent("entitywake", OnEntityWake)
        end
        inst.sg.mem.rumblesoundstate = state
        if not inst:IsAsleep() then
            OnEntityWake(inst)
        end
    end
end

local function StopRumbleSound(inst)
    if not inst.sg.statemem.keeprumblesound then
        inst.sg.mem.rumblesoundstate = false
        inst.SoundEmitter:KillSound("tentacle")
    end
end

local states=
{
    State{
        name = "idle",
		tags = { "idle"},
        onenter = function(inst)
            inst:UpdateRockstate()
            --StartRumbleSound(inst, 0)
            if inst.components.combat and inst.components.combat.target then
                inst:ForceFacePoint(inst.components.combat.target:GetPosition())
            end
            if inst.components.health and inst.components.health:GetPercent() > 0.5 and inst.rockstate == "broken_" then
                inst.rockstate = ""
                if inst.components.timer and inst.components.timer:TimerExists("impale") then
                    inst.components.timer:StopTimer("impale")
                end
            end
            inst.AnimState:PlayAnimation(inst.rockstate.."idle", false)
        end,
        events=
        {
            EventHandler("animover", function(inst)
                local target = inst.components.combat and inst.components.combat.target and inst.components.combat.target or nil
                local ready_impale = inst.components.health and inst.components.health:GetPercent() < 0.5 
                    and inst.components.timer and not inst.components.timer:TimerExists("impale")
                if target and target:IsValid() and (inst.components.combat:CanAttack(target) or ready_impale) then
                    if ready_impale then
                        inst.sg:GoToState("impale")
                    else
                        if inst:GetDistanceSqToInst(target) > 6^2 then
                            inst.sg:GoToState("impale_attack")
                        else
                            inst.sg:GoToState("attack_pre")
                        end
                    end
                else
                    if inst.components.health and inst.components.health:GetPercent() == 1 and math.random() > 0.66 then
                        inst.sg:GoToState("stiffen")
                    else
                        inst.sg:GoToState("idle")
                    end   
                end
            end),
        },
    },
    State{
        name = "animate",
		tags = { "idle","busy"},
        onenter = function(inst)
            StartRumbleSound(inst, 0)
            inst.AnimState:PlayAnimation("stiff"..inst.type.."_to_idle", false)
        end,
        timeline=
        {
            TimeEvent(5*FRAMES, function(inst) inst.SoundEmitter:PlaySound("dontstarve/tentacle/tentacle_emerge_VO") end),
            TimeEvent(29*FRAMES, function(inst) inst.sg:GoToState("idle") end),
        },
    },
    State{
        name = "stiffen",
		tags = { "idle","busy"},
        onenter = function(inst)
            StartRumbleSound(inst, 0)
            inst.type = math.random(1,3)
            inst.AnimState:PlayAnimation("idle_to_stiff"..inst.type, false)
        end,
        events=
        {
            EventHandler("animover", function(inst) inst:Statue() end),
        },       
    },
    State{
        name ="attack_pre",
        tags = {"attack","busy"},
        onenter = function(inst)
            inst:UpdateRockstate()
            inst.components.combat:StartAttack()
            inst.AnimState:PlayAnimation(inst.rockstate.."atk_pre")
            StartRumbleSound(inst, 1)
        end,
        events=
        {
            EventHandler("animover", function(inst)
                inst.sg:GoToState("attack")
            end),
        },
    },
    State{
        name = "attack",
        tags = {"attack","busy"},
        onenter = function(inst)
            inst.AnimState:PlayAnimation(inst.rockstate.."atk")
            inst.AnimState:PushAnimation(inst.rockstate.."atk_pst",false)
            if inst.components.combat and inst.components.combat.target then
                inst:ForceFacePoint(inst.components.combat.target:GetPosition())
            end
        end,

        timeline=
        {
            TimeEvent(6*FRAMES, function(inst) 
                inst.SoundEmitter:PlaySound("dontstarve/tentacle/tentacle_attack")
            end),
            TimeEvent(8*FRAMES, function(inst) 
                inst.components.combat:DoAttack() 
            end),
            TimeEvent(17*FRAMES, function(inst) 
                inst.SoundEmitter:PlaySound("dontstarve/tentacle/tentacle_hurt_VO")
                inst.SoundEmitter:PlaySound("dontstarve/creatures/rocklobster/hurt")
            end),
			TimeEvent(30*FRAMES, function(inst) 
                DoArcAttack(inst, COMBO_ARC_OFFSET, 6, 1, 1, nil)
                inst.SoundEmitter:PlaySound("dontstarve/tentacle/tentacle_attack")
            end),
            TimeEvent(31*FRAMES, function(inst) inst.sg:RemoveStateTag("attack") end),
        },

        events=
        {
            EventHandler("animqueueover", function(inst)
                inst.sg:GoToState("idle")
            end),
        },
    },
    State{
        name ="impale_attack",
        tags = {"attack","busy"},
        onenter = function(inst)
            inst:UpdateRockstate()
            inst.AnimState:PlayAnimation(inst.rockstate.."inject_pre",false)
            inst.AnimState:PushAnimation(inst.rockstate.."inject",false)
            inst.AnimState:PushAnimation(inst.rockstate.."inject_pst",false)
            
        end,
        timeline=
        {
            TimeEvent(11*FRAMES, function(inst) 
                inst.SoundEmitter:PlaySound("dontstarve/tentacle/tentacle_hurt_VO")
                inst.SoundEmitter:PlaySound("dontstarve/creatures/rocklobster/hurt")
            end),
            TimeEvent(20*FRAMES, function(inst) 
                inst:DoImpaleAttack()
            end),
        },
        events=
        {
            EventHandler("animqueueover", function(inst)
                inst.sg:GoToState("idle")
            end),
        },
    },
    State{
        name ="impale",
        tags = {"attack","busy"},
        onenter = function(inst)
            if not inst.rockstate == "broken_" then inst.rockstate = "broken_" end
            inst.AnimState:PlayAnimation(inst.rockstate.."inject_pre",false)
            inst.AnimState:PushAnimation(inst.rockstate.."inject",false)
            inst.AnimState:PushAnimation(inst.rockstate.."inject_pst",false)
            
        end,
        timeline=
        {
            TimeEvent(11*FRAMES, function(inst) 
                inst.SoundEmitter:PlaySound("dontstarve/tentacle/tentacle_hurt_VO")
                inst.SoundEmitter:PlaySound("dontstarve/creatures/rocklobster/hurt")
            end),
            TimeEvent(20*FRAMES, function(inst) 
                inst:DoImpaleSpecial()
            end),
        },
        events=
        {
            EventHandler("animqueueover", function(inst)
                inst.components.timer:StartTimer("impale",20)
                inst.sg:GoToState("idle")
            end),
        },
    },
    State{
        name = "hit",
        tags = {"busy", "hit"},

        onenter = function(inst)
            --inst.SoundEmitter:PlaySound("dontstarve/pig/grunt")
            inst.AnimState:PlayAnimation(inst.rockstate.."hit")
            inst.SoundEmitter:PlaySound("dontstarve/tentacle/tentacle_hurt_VO")
            inst.SoundEmitter:PlaySound("dontstarve/creatures/rocklobster/hurt")
            if inst.components.health and inst.components.health:GetPercent() < 0.5 then
                if inst.rockstate == "" then
                    inst.rockstate = "broken_"
                    inst.components.timer:StartTimer("impale",10)
                end            
            end
        end,

        events=
        {
            EventHandler("animover", function(inst) 
                if inst.components.health and inst.components.health:GetPercent() < 0.5 and
                     inst.components.timer and not inst.components.timer:TimerExists("impale") then
                    inst.sg:GoToState("impale")
                else
                    inst.sg:GoToState("attack_pre") 
                end
            end),
        },
    },
	State{
        name = "death",
        tags = {"busy"},

        onenter = function(inst)
            inst.SoundEmitter:PlaySound("dontstarve/tentacle/tentacle_death_VO")
            inst.AnimState:PlayAnimation("death")
            RemovePhysicsColliders(inst)
            inst.components.lootdropper:DropLoot()
        end,

        
        timeline=
        {
            TimeEvent(20*FRAMES, function(inst) inst.SoundEmitter:PlaySound("dontstarve/tentacle/tentacle_splat") end),
        },
    },

    State{
        name = "taunt",
		tags = { "taunting", "noelectrocute" },
        onenter = function(inst)
            StartRumbleSound(inst, 0)
            inst.AnimState:PlayAnimation(inst.rockstate.."atk_idle")
        end,

        onupdate = function(inst)
            local target = inst.components.combat and inst.components.combat.target
            if inst.sg.timeinstate > .75 and inst.components.combat:TryAttack() and inst.components.combat.target and inst.components.combat:CanHitTarget(inst.compon) then
                inst.sg:GoToState("attack_pre")
            elseif not target then
                inst.sg:GoToState("idle")
            end

        end,
        onexit = StopRumbleSound,
    },


    State{
        name = "frozen",
        tags = {"busy", "frozen"},

        onenter = function(inst)
            if inst.components.locomotor then
                inst.components.locomotor:StopMoving()
            end
            inst.AnimState:PlayAnimation(inst.rockstate.."frozen")
            inst.SoundEmitter:PlaySound("dontstarve/common/freezecreature")
        end,

        events =
        {
            EventHandler("onthaw", function(inst) inst.sg:GoToState("thaw") end ),
        },
    },

    State{
        name = "thaw",
        tags = {"busy", "thawing"},

        onenter = function(inst)
            if inst.components.locomotor then
                inst.components.locomotor:StopMoving()
            end
            inst.AnimState:PlayAnimation(inst.rockstate.."frozen_loop", true)
            inst.SoundEmitter:PlaySound("dontstarve/common/freezethaw", "thawing")
        end,

        onexit = function(inst)
            inst.SoundEmitter:KillSound("thawing")
        end,
    },
}
--CommonStates.AddFrozenStates(states) --AXE Not using common states because of the way the animations were named.
--[[CommonStates.AddElectrocuteStates(states, nil, nil, {
	onanimover = function(inst)
		if inst.AnimState:AnimDone() then
			inst.sg:GoToState("attack_pre")
		end
	end,
})]] -- AXE Missing electrocute animations

CommonStates.AddInitState(states, "animate")
--CommonStates.AddCorpseStates(states)

return StateGraph("um_tentacle_rocks", states, events, "animate")

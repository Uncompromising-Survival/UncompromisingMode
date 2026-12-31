require("stategraphs/commonstates")
local easing = require("easing")

local actionhandlers =
{
    ActionHandler(ACTIONS.GOHOME, "action"),
}

local function ChooseAttack(inst, target)
	target = target or inst.components.combat.target
	inst.sg:GoToState("attack", target)
	return true
end

local function TryStagger(inst)
	inst.sg:GoToState("stagger_pre")
	return true
end

local function TryHowl(inst)
	inst.sg:GoToState("howl")
	return true
end


local events =
{
	CommonHandlers.OnSleepEx(),
	CommonHandlers.OnWakeEx(),
    CommonHandlers.OnFreeze(),
	CommonHandlers.OnElectrocute(),
    CommonHandlers.OnDeath(),
    CommonHandlers.OnLocomote(true, false),

	EventHandler("attacked", function(inst, data)
		--V2C: health check since corpse shares this SG
		if inst.components.health and not inst.components.health:IsDead() then
			if CommonHandlers.TryElectrocuteOnAttacked(inst, data) then
				return
			elseif not inst.sg:HasStateTag("busy") or inst.sg:HasAnyStateTag("caninterrupt", "frozen") then
				if inst.sg:HasStateTag("staggered") then
					inst.sg:GoToState("stagger_hit")
				elseif not CommonHandlers.HitRecoveryDelay(inst) then
					inst.sg:GoToState("hit")
				end
			end
		end
	end),
	EventHandler("doattack", function(inst, data)
		if not (inst.sg:HasStateTag("busy") or inst.components.health:IsDead()) then
			ChooseAttack(inst, data ~= nil and data.target or nil)
		end
	end),
	EventHandler("dohowl", function(inst)
		if not inst.components.health:IsDead() then
			if not inst.sg:HasStateTag("busy") then
				TryHowl(inst)
			else
				inst.sg.mem.dohowl = true
			end
		end
	end),
    EventHandler("heardwhistle", function(inst, data)
        if not (inst.sg:HasStateTag("statue") or
				inst:HasTag("lunar_aligned") or
                inst.components.health:IsDead() or
                (inst.components.freezable ~= nil and inst.components.freezable:IsFrozen())) then
            if inst.components.sleeper ~= nil and inst.components.sleeper:IsAsleep() then
                inst.components.sleeper:WakeUp()
                inst.components.combat:SetTarget(nil)
            else
                if inst.components.combat:TargetIs(data.musician) then
                    inst.components.combat:SetTarget(nil)
                end
                if not inst.sg:HasStateTag("howling") then
                    inst.sg:GoToState("howl", {count=2})
                end
            end
        end
    end),

	EventHandler("chomp", function(inst, data)
		if data ~= nil and data.target ~= nil and not inst.components.health:IsDead() then
			if inst.sg:HasStateTag("chewing") then
				inst.sg:GoToState("chomp_pre_from_loop", data.target)
			elseif not inst.sg:HasStateTag("busy") then
				inst.sg:GoToState("chomp_pre", data.target)
			end
		end
	end),

	-- Corpse handlers
	CommonHandlers.OnCorpseChomped(),
}


local states =
{
    State{
        name = "idle",
        tags = { "idle" },

        onenter = function(inst)
			inst.components.locomotor:StopMoving()
			if not inst.AnimState:IsCurrentAnimation("idle_loop") then
				inst.AnimState:PlayAnimation("idle_loop", true)
			end
			inst.SoundEmitter:PlaySound(inst.sounds.idle)
			inst.sg:SetTimeout(inst.AnimState:GetCurrentAnimationLength())
        end,

		ontimeout = function(inst)
			inst.sg:GoToState("idle")
		end,
    },

	State{
		name = "hit",
		tags = { "hit", "busy" },

		onenter = function(inst)
			inst.components.locomotor:StopMoving()
			inst.AnimState:PlayAnimation("hit")
			inst.SoundEmitter:PlaySound(inst.sounds.hit)
			CommonHandlers.UpdateHitRecoveryDelay(inst)
		end,

		timeline =
		{
			FrameEvent(9, function(inst)
				if (inst.sg.mem.dostagger and TryStagger(inst)) or
					(inst.sg.mem.dohowl and TryHowl(inst)) or
					(inst.sg.statemem.doattack ~= nil and ChooseAttack(inst, inst.sg.statemem.doattack))
				then
					return
				end
				inst.sg.statemem.doattack = nil
				inst.sg:RemoveStateTag("busy")
			end),
		},

		events =
		{
			EventHandler("doattack", function(inst, data)
				if not inst.sg.mem.dostagger then
					if not inst.sg:HasStateTag("busy") then
						ChooseAttack(inst, data ~= nil and data.target or nil)
					else
						inst.sg.statemem.doattack = data ~= nil and data.target or nil
					end
				end
				return true
			end),
			EventHandler("animover", function(inst)
				if inst.AnimState:AnimDone() then
					inst.sg:GoToState("idle")
				end
			end),
		},
	},
	State{
		name = "death",
		tags = { "dead", "busy", "noattack" },

		onenter = function(inst)
			inst.components.locomotor:Stop()
			inst.AnimState:PlayAnimation("death")
			inst:DropDeathLoot()
			inst.SoundEmitter:PlaySound(inst.sounds.death)

			if inst.components.burnable ~= nil and inst.components.burnable.nocharring then
				inst.components.burnable.fastextinguish = true
				inst.components.burnable:SetBurnTime(0)
			end
		end,

		timeline =
		{
			FrameEvent(19, function(inst)
				if inst.components.burnable ~= nil and inst.components.burnable.nocharring then
					inst.components.burnable:Extinguish()
				end
			end),
		},

		events =
		{
            CommonHandlers.OnCorpseDeathAnimOver(),
		},
	},

	--------------------------------------------------------------------------

	State{
		name = "attack",
		tags = { "attack", "busy" },

		onenter = function(inst, target)
			inst.components.locomotor:StopMoving()
			inst.AnimState:PlayAnimation("atk")
			inst.SoundEmitter:PlaySound(inst.sounds.attack)
			if target ~= nil and target:IsValid() then
				if inst.components.combat:TargetIs(target) then
					inst.components.combat:StartAttack()
				end
				inst:ForceFacePoint(target.Transform:GetWorldPosition())
				inst.sg.statemem.target = target
			end
		end,

		timeline =
		{
			FrameEvent(11, function(inst)
				inst.components.combat:DoAttack()
			end),
			FrameEvent(20, function(inst)
				if inst.sg.mem.dostagger and TryStagger(inst) then
					return
				end
				inst.sg:AddStateTag("caninterrupt")
			end),
			FrameEvent(31, function(inst)
				inst.sg:RemoveStateTag("busy")
			end),
		},

		events =
		{
			EventHandler("animover", function(inst)
				if inst.AnimState:AnimDone() then
					inst.sg:GoToState("idle")
				end
			end),
		},
	},

	State{
		name = "chomp_pre",
		tags = { "busy" },

		onenter = function(inst, target)
			inst.components.locomotor:StopMoving()
			inst.AnimState:PlayAnimation("eat_pre")
			inst.SoundEmitter:PlaySound(inst.sounds.attack)
			if target ~= nil and target:IsValid() then
				inst.components.combat:StartAttack()
				inst:ForceFacePoint(target.Transform:GetWorldPosition())
				inst.sg.statemem.target = target
			end
		end,

		timeline =
		{
			FrameEvent(1, function(inst)
				inst.sg:GoToState("chomp_pre_timeline_from_frame1", inst.sg.statemem.target)
			end),
		},
	},

	State{
		name = "chomp_pre_from_loop",

		onenter = function(inst, target)
			inst.components.locomotor:StopMoving()
			inst.AnimState:PlayAnimation("eat_pre")
			inst.SoundEmitter:PlaySound(inst.sounds.attack, nil, 0.75)
			if target ~= nil and target:IsValid() then
				inst.components.combat:StartAttack()
				inst:ForceFacePoint(target.Transform:GetWorldPosition())
			else
				target = nil
			end
			inst.AnimState:SetFrame(1)
			inst.sg:GoToState("chomp_pre_timeline_from_frame1", target)
		end,
	},

	State{
		name = "chomp_pre_timeline_from_frame1",
		tags = { "busy" },

		onenter = function(inst, target)
			inst.sg.statemem.target = target
		end,

		timeline =
		{
			FrameEvent(12 - 1, function(inst)
				local target = inst.sg.statemem.target
				if target ~= nil and target:IsValid() and
					inst:IsNear(target, inst.components.combat:GetHitRange() + target:GetPhysicsRadius(0))
				then
					target:PushEvent("chomped", { eater = inst, amount = 2 })
				else
					inst.sg.statemem.target = nil
				end
				inst:ClearBufferedAction()
			end),
		},

		events =
		{
			EventHandler("animover", function(inst)
				if inst.AnimState:AnimDone() then
					if inst.sg.mem.dostagger and TryStagger(inst) then
						return
					end
					inst.sg:GoToState(inst.sg.statemem.target ~= nil and "chomp_loop" or "chomp_pst")
				end
			end),
		},
	},

	State{
		name = "chomp_loop",
		tags = { "chewing", "busy", "caninterrupt" },

		onenter = function(inst, numlooped)
			inst.sg.statemem.numlooped = numlooped or 1
			inst.components.locomotor:StopMoving()
			if not inst.AnimState:IsCurrentAnimation("eat_loop") then
				inst.AnimState:PlayAnimation("eat_loop", true)
			end
			inst.SoundEmitter:PlaySound("rifts3/chewing/warg")
			inst.sg:SetTimeout(inst.AnimState:GetCurrentAnimationLength())
		end,

		ontimeout = function(inst)
			if inst.sg.statemem.numlooped > 1 and inst.sg.mem.dohowl then
				inst.sg:GoToState("chomp_pst")
			elseif inst.sg.statemem.numlooped < 4 then
				inst.sg:GoToState("chomp_loop", inst.sg.statemem.numlooped + 1)
			else
				inst.sg:GoToState("chomp_pst")
			end
		end,
	},

	State{
		name = "chomp_pst",
		tags = { "busy", "caninterrupt" },

		onenter = function(inst)
			inst.components.locomotor:StopMoving()
			inst.AnimState:PlayAnimation("eat_pst")
		end,

		timeline =
		{
			FrameEvent(8, function(inst)
				if inst.sg.mem.dohowl and TryHowl(inst) then
					return
				end
				inst.sg:RemoveStateTag("busy")
			end),
		},

		events =
		{
			EventHandler("animover", function(inst)
				if inst.AnimState:AnimDone() then
					inst.sg:GoToState("idle")
				end
			end),
		},
	},

    State{
        name = "howl",
        tags = { "busy", "howling" },

        onenter = function(inst, data)
            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("howl")
            inst.SoundEmitter:PlaySound(inst.sounds.howl)
            inst.sg.statemem.count = data and data.count or nil
			inst.sg.mem.dohowl = nil
        end,

        timeline =
        {
            TimeEvent(10 * FRAMES, function(inst)
                --AXE Maybe force play a sound here
            end),
        },

        events =
        {
            EventHandler("animover", function(inst)
                if inst.sg.statemem.count ~= nil and inst.sg.statemem.count > 1 then
                    inst.sg:GoToState("howl", {count=inst.sg.statemem.count - 1})
                else
                    inst.sg:GoToState("idle")
                end
            end),
        },
    },


	--------------------------------------------------------------------------

	State{
		name = "stagger_pre",
		tags = { "staggered", "busy", "nosleep", "noelectrocute" },

		onenter = function(inst)
			inst.sg.mem.dostagger = nil
			inst.sg.mem.dohowl = nil
			inst.components.locomotor:Stop()
			inst.AnimState:PlayAnimation("stagger_pre")
			inst.components.timer:StopTimer("stagger")
			inst.components.timer:StartTimer("stagger", TUNING.MUTATED_WARG_STAGGER_TIME)
			inst.components.timer:StopTimer("flamethrower_cd")
			inst.components.timer:StartTimer("flamethrower_cd", TUNING.MUTATED_WARG_STAGGER_TIME + TUNING.MUTATED_WARG_FLAMETHROWER_CD * (0.5 + math.random() * 0.5))
			inst.SoundEmitter:PlaySound(inst.sounds.hit)

			if inst.sg.lasttags["electrocute"] then
				local dt = 12 * FRAMES
				inst.AnimState:SetTime(dt)
				inst.sg:FastForward(dt)
			end
		end,

		timeline =
		{
			FrameEvent(24, function(inst)
				inst.sg:RemoveStateTag("noelectrocute")
				inst.sg:AddStateTag("caninterrupt")
			end),
		},

		events =
		{
			EventHandler("animover", function(inst)
				if inst.AnimState:AnimDone() then
					inst.sg:GoToState(inst.components.timer:TimerExists("stagger") and "stagger_idle" or "stagger_pst")
				end
			end),
		},
	},

	State{
		name = "stagger_idle",
		tags = { "staggered", "busy", "caninterrupt", "nosleep" },

		onenter = function(inst)
			if not inst.components.timer:TimerExists("stagger") then
				inst.sg:GoToState("stagger_pst")
				return
			end
			inst.AnimState:PlayAnimation("stagger", true)
		end,

		events =
		{
			EventHandler("timerdone", function(inst, data)
				if data ~= nil and data.name == "stagger" then
					inst.sg:GoToState("stagger_pst")
				end
			end),
		},
	},

	State{
		name = "stagger_hit",
		tags = { "staggered", "busy", "hit", "nosleep" },

		onenter = function(inst)
			inst.components.locomotor:Stop()
			inst.AnimState:PlayAnimation("stagger_hit")
		end,

		timeline =
		{
			FrameEvent(9, function(inst)
				if inst.components.timer:TimerExists("stagger") then
					inst.sg:AddStateTag("caninterrupt")
				end
			end),
			FrameEvent(16, function(inst)
				if not inst.components.timer:TimerExists("stagger") then
					inst.sg:GoToState("stagger_pst", true)
					return
				end
				inst.sg.statemem.cangetup = true
			end),
		},

		events =
		{
			EventHandler("timerdone", function(inst, data)
				if data ~= nil and data.name == "stagger" and inst.sg.statemem.cangetup then
					inst.sg:GoToState("stagger_pst", true)
				end
			end),
			EventHandler("animover", function(inst)
				if inst.AnimState:AnimDone() then
					if inst.components.timer:TimerExists("stagger") then
						inst.sg:GoToState("stagger_idle")
					else
						inst.sg:GoToState("stagger_pst", true)
					end
				end
			end),
		},
	},

	State{
		name = "stagger_pst",
		tags = { "staggered", "busy", "nosleep" },

		onenter = function(inst, nohit)
			inst.AnimState:PlayAnimation("stagger_pst")
			if nohit then
				inst.sg:AddStateTag("noelectrocute")
			else
				inst.sg:AddStateTag("caninterrupt")
			end
			if inst.components.sleeper ~= nil then
				inst.components.sleeper:WakeUp()
			end
		end,

		timeline =
		{
			FrameEvent(10, function(inst) inst.SoundEmitter:PlaySound(inst.sounds.sleep) end),
			FrameEvent(11, function(inst)
				inst.sg:RemoveStateTag("staggered")
				inst.sg:RemoveStateTag("caninterrupt")
				inst.sg:RemoveStateTag("noelectrocute")
			end),
			CommonHandlers.OnNoSleepFrameEvent(66, function(inst)
				if inst.sg.mem.dostagger and TryStagger(inst) then
					return
				end
				inst.sg:RemoveStateTag("nosleep")
				inst.sg:AddStateTag("caninterrupt")
			end),
			FrameEvent(39, function(inst) inst.SoundEmitter:PlaySound(inst.sounds.idle) end),
			FrameEvent(99, function(inst)
				inst.sg:RemoveStateTag("busy")
			end),
		},

		events =
		{
			EventHandler("animover", function(inst)
				if inst.AnimState:AnimDone() then
					inst.sg:GoToState("idle")
				end
			end),
		},
	},

	--------------------------------------------------------------------------
}

CommonStates.AddCorpseStates(states, nil,
{
    corpseonerode = function(inst)
        if inst.components.burnable and inst.components.burnable:IsBurning() then
            inst.components.burnable.fastextinguish = true
            inst.components.burnable:KillFX()
        end
    end,
}, "wargcorpse")
CommonStates.AddRunStates(states,
{
    runtimeline =
    {
        TimeEvent(5 * FRAMES, function(inst)
            PlayFootstep(inst)
            inst.SoundEmitter:PlaySound(inst.sounds.idle)
        end),
    },
})

CommonStates.AddSleepExStates(states,
{
	starttimeline =
	{
		FrameEvent(22, function(inst)
			inst.sg:RemoveStateTag("caninterrupt")
		end),
	},
    sleeptimeline =
    {
        TimeEvent(0 * FRAMES, function(inst) inst.SoundEmitter:PlaySound(inst.sounds.sleep) end),
    },
	waketimeline =
	{
		CommonHandlers.OnNoSleepFrameEvent(18, function(inst)
			if inst.sg.mem.dostagger and TryStagger(inst) then
				return
			end
			inst.sg:RemoveStateTag("nosleep")
			inst.sg:AddStateTag("caninterrupt")
		end),
		FrameEvent(24, function(inst)
			inst.sg:RemoveStateTag("busy")
		end),
	},
},
{
	onsleep = function(inst)
		inst.sg:AddStateTag("caninterrupt")
		inst.sg.mem.dostagger = nil
		inst.sg.mem.dohowl = nil
	end,
})

CommonStates.AddFrozenStates(states)

CommonStates.AddElectrocuteStates(states,
nil, --timeline
{	--anims
	loop = function(inst)
		if inst.sg.lasttags["staggered"] then
			inst.sg:AddStateTag("staggered")
			inst.override_combat_fx_height = "low"
			return "staggered_shock_loop"
		end
	end,
	pst = function(inst)
		if inst.sg.lasttags["staggered"] then
			inst.sg:AddStateTag("staggered")
			return "staggered_shock_pst"
		end
	end,
},
{	--fns
	loop_onenter = function(inst)
		if inst.sg:HasStateTag("staggered") then
			--V2C: can change this back since fx is already spawned at this point
			inst.override_combat_fx_height = nil
		end
	end,
	pst_onenter = function(inst)
		if inst.sg.mem.dostagger and not inst.sg:HasStateTag("staggered") then
			TryStagger(inst)
		end
	end,
	onanimover = function(inst)
		if inst.AnimState:AnimDone() then
			if not inst.sg:HasStateTag("staggered") then
				inst.sg:GoToState("idle")
			elseif inst.components.timer:TimerExists("stagger") then
				inst.sg:GoToState("stagger_idle")
			else
				inst.sg:GoToState("stagger_pst", true)
			end
		end
	end,
})

CommonStates.AddIdle(states, "idle")
CommonStates.AddInitState(states, "idle")

return StateGraph("um_cuddles", states, events, "init", actionhandlers)

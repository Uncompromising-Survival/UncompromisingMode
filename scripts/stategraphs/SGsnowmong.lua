require("stategraphs/commonstates")

local AOE_TARGET_MUST_TAGS = {"_combat"}
local AOE_TARGET_CANT_TAGS = {"INLIMBO", "flight", "invisible", "notarget", "noattack", "snowish", "wall", "structure"}

local function DoAOEAttack(inst)
    inst.components.combat.ignorehitrange = true
    local radius = inst.components.combat:GetHitRange()
    local x, y, z = inst.Transform:GetWorldPosition()
    for i, ent in ipairs(TheSim:FindEntities(x, y, z, radius + 3, AOE_TARGET_MUST_TAGS, AOE_TARGET_CANT_TAGS)) do
        if ent ~= inst and ent:IsValid() and not (ent.components.health and ent.components.health:IsDead())
            and inst.components.combat:CanTarget(ent) then
            local range = radius + ent:GetPhysicsRadius(0)
            if inst:GetDistanceSqToInst(ent) <= range * range then
                inst.components.combat:DoAttack(ent)
            end
        end
    end
    inst.components.combat.ignorehitrange = nil
end

local actionhandlers =
{
    ActionHandler(ACTIONS.STEALMOLEBAIT, function(inst)
        return inst.isunder and "steal_pre_under" or "steal"
    end),
    ActionHandler(ACTIONS.MOLEPEEK, "peek"),
}

local events =
{
    CommonHandlers.OnSleep(),
    CommonHandlers.OnDeath(),
    EventHandler("doattack", function(inst, data)
        if not inst.components.health:IsDead() and (inst.sg:HasStateTag("hit") or not inst.sg:HasStateTag("busy")) then
            if inst.isunder then
                inst.sg:GoToState("enter", true)
            else
                inst.sg:GoToState("attack", data.target)
            end
        end
    end),
    --[[EventHandler("attacked", function(inst)
        if inst.components.health:GetPercent() > 0 and not inst.sg:HasStateTag("busy") then
            inst.sg:GoToState("hit")
        end
    end),]]
    EventHandler("locomote", function(inst)
        if not inst.sg:HasAnyStateTag("idle", "moving") then
            return
        elseif inst.components.locomotor:WantsToMoveForward() then
            if inst.isunder then
                if not inst.sg:HasStateTag("moving") then
                    inst.sg:GoToState("walk_pre")
                end
            else
                inst.sg:GoToState("exit")
            end
        elseif inst.sg:HasStateTag("moving") then
            inst.sg:GoToState("walk_pst")
        else
            if not inst.sg:HasStateTag("idle") then
                inst.sg:GoToState("idle")
            end
        end
    end),
}

local states =
{
    State{
        name = "enter",
        tags = {"busy"},

        onenter = function(inst, attack)
            inst.Physics:Stop()
            inst:SetAbovePhysics()
            inst.AnimState:PlayAnimation("enter")
            inst.SoundEmitter:KillSound("walkloop")
            inst.sg.statemem.attackUponSurfacing = attack
        end,

        timeline =
        {
            TimeEvent(16 * FRAMES, function(inst) inst.SoundEmitter:PlaySound("UCSounds/Grub/emerge") end),
        },

        events =
        {
            EventHandler("animover", function(inst)
                if inst.AnimState:AnimDone() then
                    if inst.sg.statemem.attackUponSurfacing then
                        inst.sg:GoToState("attack", inst.components.combat.target)
                    else
                        inst.sg:GoToState("idle")
                    end
                end
            end)
        },
    },

    State{
        name = "exit",
        tags = {"busy"},

        onenter = function(inst)
            inst.Physics:Stop()
            inst:SetAbovePhysics()
            inst.AnimState:PlayAnimation("exit")
        end,

        timeline =
        {
            TimeEvent(1 * FRAMES, function(inst) inst.SoundEmitter:PlaySound("UCSounds/Grub/jump") end),
            TimeEvent(22 * FRAMES, DoAOEAttack),
            TimeEvent(20 * FRAMES, function(inst) inst.SoundEmitter:PlaySound("UCSounds/Grub/submerge") end),
            TimeEvent(33 * FRAMES, function(inst) inst.SoundEmitter:PlaySound("UCSounds/Grub/dig") end),
            TimeEvent(39 * FRAMES, function(inst) inst.SoundEmitter:PlaySound("UCSounds/Grub/dig") end),
            TimeEvent(49 * FRAMES, function(inst) inst.SoundEmitter:PlaySound("UCSounds/Grub/dig") end),
            TimeEvent(54 * FRAMES, function(inst) inst.SoundEmitter:PlaySound("UCSounds/Grub/dig") end),
        },

        events =
        {
            EventHandler("animover", function(inst)
                if inst.AnimState:AnimDone() then
                    inst:SetUnderPhysics()
                    inst.sg:GoToState("idle")
                end
            end)
        },
    },

    State{
        name = "idle",
        tags = {"idle", "canrotate"},

        onenter = function(inst, playanim)
            inst.Physics:Stop()
            inst.SoundEmitter:KillSound("walkloop")
            if inst.isunder then
                inst.sg:AddStateTag("noattack")
				inst.sg:AddStateTag("noelectrocute")
            end
            if playanim then
                inst.AnimState:PlayAnimation(playanim)
                inst.AnimState:PushAnimation(inst.isunder and "idle_under" or "idle")
            else
                inst.AnimState:PlayAnimation(inst.isunder and "idle_under" or "idle", true)
            end
        end,
    },

    State{
        name = "walk_pre",
        tags = {"moving", "canrotate", "noattack", "noelectrocute"},

        onenter = function(inst)
            inst:SetUnderPhysics()
            inst.AnimState:PlayAnimation("walk_pre")
            if not inst.SoundEmitter:PlayingSound("walkloop") then
                inst.SoundEmitter:PlaySound("dontstarve/creatures/worm/move", "walkloop")
            end
            inst.components.locomotor:WalkForward()
        end,

        events =
        {
            EventHandler("animover", function(inst) if inst.AnimState:AnimDone() then inst.sg:GoToState("walk") end end),
        }
    },

    State{
        name = "walk",
        tags = {"moving", "canrotate", "noattack", "noelectrocute"},

        onenter = function(inst)
            inst:SetUnderPhysics()
            inst.components.locomotor:WalkForward()
            inst.AnimState:PlayAnimation("walk_loop", true)
        end,
    },

    State{
        name = "walk_pst",
        tags = {"canrotate", "noattack", "noelectrocute"},

        onenter = function(inst)
            inst:SetUnderPhysics()
            inst.components.locomotor:StopMoving()

            local should_softstop = false
            if should_softstop then
                inst.AnimState:PushAnimation("walk_pst")
            else
                inst.AnimState:PlayAnimation("walk_pst")
            end

            inst.SoundEmitter:KillSound("walkloop")
        end,

        events =
        {
            EventHandler("animover", function(inst) if inst.AnimState:AnimDone() then inst.sg:GoToState("idle") end end),
        }
    },

    State{
        name = "attack",
        tags = {"attack", "busy"},

        onenter = function(inst, target)
            inst.Physics:Stop()
            inst:SetAbovePhysics()
            inst.components.combat:StartAttack()
            inst.AnimState:PlayAnimation("action")
            inst.sg.statemem.target = target
        end,

        timeline =
        {
            TimeEvent(8 * FRAMES, function(inst) inst.components.combat:DoAttack(inst.sg.statemem.target) end),
            TimeEvent(2 * FRAMES, function(inst) inst.SoundEmitter:PlaySound("UCSounds/Grub/attack") end),
        },

        events =
        {
            EventHandler("animover", function(inst) if inst.AnimState:AnimDone() then inst.sg:GoToState("idle") end end),
        },
    },

	State{
		name = "hit",
		tags = {"busy", "hit"},

		onenter = function(inst)
			inst.Physics:Stop()
            inst:SetAbovePhysics()
            inst.AnimState:PlayAnimation("hit")
            inst.SoundEmitter:PlaySound("UCSounds/Grub/hit")
		end,

		events =
		{
			EventHandler("animover", function(inst) if inst.AnimState:AnimDone() then inst.sg:GoToState("idle") end end),
		},
	},

    State{
        name = "sleep",
        tags = {"busy", "sleeping"},

        onenter = function(inst) 
            inst.components.locomotor:StopMoving()
            if inst.isunder then
                inst:SetAbovePhysics()
                inst.AnimState:PlayAnimation("enter")
                inst.SoundEmitter:PlaySound("UCSounds/Grub/emerge")
                inst.AnimState:PushAnimation("sleep_pre", false)
            else
                inst.AnimState:PlayAnimation("sleep_pre")
            end
        end,

        events =
        {
            EventHandler("animqueueover", function(inst) if inst.AnimState:AnimDone() then inst.sg:GoToState("sleeping") end end),
            EventHandler("onwakeup", function(inst) inst.sg:GoToState("wake") end),
        },
    },

    State{
        name = "sleeping",
        tags = {"busy", "sleeping"},

        onenter = function(inst)
            inst:SetAbovePhysics()
            inst.AnimState:PlayAnimation("sleep_loop")
        end,

        timeline =
        {

            TimeEvent(11 * FRAMES, function(inst) inst.SoundEmitter:PlaySound("UCSounds/Grub/sleepin") end),
            TimeEvent(37 * FRAMES, function(inst) inst.SoundEmitter:PlaySound("UCSounds/Grub/sleepout") end),
        },

        events =
        {
            EventHandler("animover", function(inst) if inst.AnimState:AnimDone() then inst.sg:GoToState("sleeping") end end),
            EventHandler("onwakeup", function(inst) inst.sg:GoToState("wake") end),
        },
    },

    State{
        name = "wake",
        tags = {"busy", "waking"},

        onenter = function(inst)
            inst.components.locomotor:StopMoving()
            inst.AnimState:PlayAnimation("sleep_pst")
            if inst.components.sleeper and inst.components.sleeper:IsAsleep() then
                inst.components.sleeper:WakeUp()
            end
        end,

        events =
        {
            EventHandler("animover", function(inst) if inst.AnimState:AnimDone() then inst.sg:GoToState("idle") end end),
        },
    },

    State{
        name = "death",
        tags = {"busy"},

        onenter = function(inst)
            inst.AnimState:PlayAnimation("death")
            inst.Physics:Stop()
            inst:SetAbovePhysics()
            RemovePhysicsColliders(inst)
            inst.components.lootdropper:DropLoot(inst:GetPosition())
            inst.components.lootdropper:SpawnLootPrefab(TheWorld.state.iswinter and math.random() > .75 and "um_ice_tail" or "smallmeat")
            inst:TryGemologyLoot()
        end,

        timeline =
        {
            TimeEvent(3 * FRAMES, function(inst) inst.SoundEmitter:PlaySound("UCSounds/Grub/death") end),
        },
    },

    State{
        name = "peek",
        tags = {"busy"},

        onenter = function(inst)
            inst.Physics:Stop()
            inst:SetAbovePhysics()
            inst.SoundEmitter:KillSound("walkloop")
            inst.AnimState:PlayAnimation("enter")
            inst:PerformBufferedAction()
        end,

        timeline =
        {
            TimeEvent(16 * FRAMES, function(inst) inst.SoundEmitter:PlaySound("UCSounds/Grub/emerge") end),
        },

        events =
        {
            EventHandler("animover", function(inst) if inst.AnimState:AnimDone() then inst.sg:GoToState("exit") end end),
        },
    },

    State{
        name = "steal_pre_under",
        tags = {"busy"},
        onenter = function(inst)
            inst.Physics:Stop()
            inst:SetAbovePhysics()
            inst.SoundEmitter:KillSound("walkloop")
            inst.AnimState:PlayAnimation("enter")
        end,

        timeline =
        {
            TimeEvent(1 * FRAMES, function(inst) inst.SoundEmitter:PlaySound("UCSounds/Grub/emerge") end),
        },

        events =
        {
            EventHandler("animover", function(inst) if inst.AnimState:AnimDone() then inst.sg:GoToState("steal") end end),
        },
    },

    State{
        name = "steal",
        tags = {"busy", "canrotate"},
        onenter = function(inst)
            inst.Physics:Stop()
            inst:SetAbovePhysics()
            inst.AnimState:PlayAnimation("action")
        end,

        timeline =
        {
            TimeEvent(9 * FRAMES, function(inst) inst.SoundEmitter:PlaySound("UCSounds/Grub/attack") end),
            TimeEvent(12 * FRAMES, function(inst) inst:IntegrateSnowStuff() end),
        },

        events =
        {
            EventHandler("animover", function(inst) if inst.AnimState:AnimDone() then inst.sg:GoToState("exit") end end),
        },
    },
}

CommonStates.AddInitState(states, "idle")

return StateGraph("snowmong", states, events, "init", actionhandlers)
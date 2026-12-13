local env = env
GLOBAL.setfenv(1, GLOBAL)
-----------------------------------------------------------------

local BOUNCESTUFF_MUST_TAGS = {"_inventoryitem"}
local BOUNCESTUFF_CANT_TAGS = {"locomotor", "INLIMBO"}

local function shield_fxanim(inst)
    inst._fx.AnimState:PlayAnimation("hit")
    inst._fx.AnimState:PushAnimation("idle_loop")
end

local function ClearRecentlyBounced(inst, other)
    inst.sg.mem.recentlybounced[other] = nil
end

local function SmallLaunch(inst, launcher, basespeed)
    local hp = inst:GetPosition()
    local pt = launcher:GetPosition()
    local vel = (hp - pt):GetNormalized()
    local speed = basespeed * 2 + math.random() * 2
    local angle = math.atan2(vel.z, vel.x) + (math.random() * 20 - 10) * DEGREES
    inst.Physics:Teleport(hp.x, .1, hp.z)
    inst.Physics:SetVel(math.cos(angle) * speed, 1.5 * speed + math.random(), math.sin(angle) * speed)

    launcher.sg.mem.recentlybounced[inst] = true
    launcher:DoTaskInTime(.6, ClearRecentlyBounced, inst)
end

local function BounceStuff(inst) --Possibly upvaluehack this function in the future?
    if not inst.sg.mem.recentlybounced then
        inst.sg.mem.recentlybounced = {}
    end
    local x, y, z = inst.Transform:GetWorldPosition()
    local ents = TheSim:FindEntities(x, y, z, 6, BOUNCESTUFF_MUST_TAGS, BOUNCESTUFF_CANT_TAGS)
    for i, v in ipairs(ents) do
        if v:IsValid() and not (v.components.inventoryitem.nobounce or inst.sg.mem.recentlybounced[v]) and v.Physics and v.Physics:IsActive() then
            local distsq = v:GetDistanceSqToPoint(x, y, z)
            local intensity = math.clamp((36 - distsq) / 27, 0, 1)
            SmallLaunch(v, inst, intensity)
        end
    end
end

local function SetUpProjectiles(inst)
    for i = 1, 2 do
        inst:LaunchProjectile(inst)
    end
end

env.AddStategraphPostInit("minotaur", function(inst)
    local events =
    {
        EventHandler("arena_return", function(inst, data)
            if not (inst.components.health and inst.components.health:IsDead()) and (not inst.sg:HasAnyStateTag("busy", "frozen") or inst.sg:HasStateTag("hit")) then
                inst.sg:GoToState("arena_return_pre")
            end
        end)
    }

    local doattackeventhandler = inst.events["doattack"] --Event handler to force the leap if we haven't done the leap for long enough (brainside leap still independent
    local doattackeventhandler_fn = doattackeventhandler and doattackeventhandler.fn
    if doattackeventhandler_fn then
        doattackeventhandler.fn = function(inst, data, ...)
            if not (inst.sg:HasStateTag("busy") or inst.components.health and inst.components.health:IsDead()) then
                if inst.forcebelch and inst.components.combat and inst.components.combat.target and not inst.sg:HasStateTag("running") then
                    inst.sg:GoToState("belch")
                else
                    if inst.forceleap and inst.components.combat and inst.components.combat.target and inst.components.combat.target:IsValid() and inst:GetDistanceSqToInst(inst.components.combat.target) < 15^2 then
                        inst.sg:GoToState("leap_attack_pre", inst.components.combat.target)
                    else
                        doattackeventhandler_fn(inst, data, ...)
                    end
                end
            end
        end
    end

    local attackedeventhandler = inst.events["attacked"]
    local attackedeventhandler_fn = attackedeventhandler and attackedeventhandler.fn
    if attackedeventhandler_fn then
        attackedeventhandler.fn = function(inst, data, ...)
            if inst:HasTag("forcefield") then
                shield_fxanim(inst)
            else
                attackedeventhandler_fn(inst, data, ...)
            end
        end
    end

    local runstartstate = inst.states["run_start"]
    local runstartstate_onenter = runstartstate and runstartstate.onenter
    if runstartstate_onenter then
        runstartstate.onenter = function(inst, ...)
            local target = inst.components.combat.target
            if inst.forceleap and target then
                inst.sg:GoToState("leap_attack_pre", target)
                return
            end
            return runstartstate_onenter(inst, ...)
        end
    end

    ------------------------------------------------------------
    local stunpststate = inst.states["stun_pst"]
    local stunpststate_events_animover = stunpststate and stunpststate.events["animover"]
    local stunpststate_events_animover_fn = stunpststate_events_animover and stunpststate_events_animover.fn
    if stunpststate_events_animover_fn then
        stunpststate_events_animover.fn = function(inst, ...)
            if inst.forcebelch then
                inst.sg:GoToState("belch")
                return
            end
            return stunpststate_events_animover_fn(inst, ...)
        end
    end

    local leapattackpststate = inst.states["leap_attack_pst"]
    local leapattackpststate_events_animover = leapattackpststate and leapattackpststate.events["animover"]
    local leapattackpststate_events_animover_fn = leapattackpststate_events_animover and leapattackpststate_events_animover.fn
    if leapattackpststate_events_animover_fn then
        leapattackpststate_events_animover.fn = function(inst, ...)
            if inst.forcebelch then --Both of these calls are to make AG belch if it can and is getting up from being stunned
                inst.sg:GoToState("belch")
                return
            end
            return leapattackpststate_events_animover_fn(inst, ...)
        end
    end
    ------------------------------------------------------------
    local leapattackstate = inst.states["leap_attack"]
    local leapattackstate_events_animover = leapattackstate and leapattackstate.events["animover"]
    if leapattackstate_events_animover then
        leapattackstate_events_animover.fn = function(inst) --Less intrusive than redoing the whole leap_attack state
            inst.forceleap = false
            ----------------------------------------------- Break any organ shields.
            if inst.components.combat and inst.components.combat.target and ((inst.combo < math.random(2, 3) and (inst.components.health:GetPercent() > .3 and inst.components.health:GetPercent() < .6)) or (inst.combo < math.random(4, 5) and inst.components.health:GetPercent() < .3)) then
                inst.sg:GoToState("leap_attack_pre_quick", inst.components.combat.target) -- Leap attack combo depends on how much health the AG has
                inst.SoundEmitter:PlaySound("ancientguardian_rework/minotaur2/groundpound") -- it won't combo if it doesn't have low enough health and
                inst.combo = inst.combo + 1 -- the lower it gets, the longer the combo can possibly go.
            else
                inst.components.groundpounder.numRings = 2
                inst.combo = 0
                UMCommonFns.RestartTimer(inst, {name = "forceleapattack", time = 30 + math.random(0, 15)}) -- Secondary means to force the leap if the player is never in position for it to happen naturally.
                if inst:jumpland() then
                    inst.sg:GoToState("leap_attack_pst")
                    inst.SoundEmitter:PlaySound("ancientguardian_rework/minotaur2/groundpound")
                elseif inst.components.health and inst.components.health:GetPercent() < .6 then
                    inst.sg:GoToState("stun", {land_stun = true})
                else
                    inst.sg:GoToState("leap_attack_pst")
                end
            end
        end
    end

    local states =
    {
        State{ --This state is almost a perfect copy of the leap_attack_pre state... it uses different time paramaters so that it passes quicker
            name = "leap_attack_pre_quick",
            tags = {"attack", "busy", "leapattack", "newbuild"},

            onenter = function(inst)
                UMCommonFns.RestartTimer(inst, {name = "leapattack_cooldown", time = 15})
                inst.components.locomotor:Stop()
                inst.AnimState:SetBank("um_minotaur_actions")
                inst.AnimState:SetBuild("um_minotaur_actions")
                inst.AnimState:PlayAnimation("jump_atk_pre_quick")
                inst.sg.statemem.startpos = Vector3(inst.Transform:GetWorldPosition())
                inst:DoTaskInTime(0.5,function()
                    local target = inst.components.combat.target or nil
                    if target then
                        inst.sg.statemem.targetpos = Vector3(inst.components.combat.target.Transform:GetWorldPosition())
                        inst:ForceFacePoint(inst.sg.statemem.targetpos)
                    else
                        local range = 6 -- overshoot range
                        local theta = inst.Transform:GetRotation()*DEGREES
                        local offset = Vector3(range * math.cos( theta ), 0, -range * math.sin( theta ))
                        if inst.sg.statemem.startpos then
                            inst.sg.statemem.targetpos = Vector3(inst.sg.statemem.startpos.x + offset.x, 0, inst.sg.statemem.startpos.z + offset.z)
                        else
                            inst.sg.statemem.targetpos = Vector3(inst.Transform:GetWorldPosition())
                        end
                    end
                end)
                inst.sg:SetTimeout(1)
            end,

            onexit = function(inst)
                inst.AnimState:SetBank("rook")
                if inst.components.health:GetPercent() > 0.6 then
                    inst.AnimState:SetBuild("rook_rhino")
                else
                    inst.AnimState:SetBuild("rook_rhino_damaged_build")
                end
            end,

            ontimeout = function(inst, target)
                inst.components.groundpounder.numRings = 2 -- The quick combo jumps have a smaller groundpound than the first one, which gives a longer window for the player to move.
                if inst.sg.statemem.targetpos then
                    inst.sg:GoToState("leap_attack", {targetpos = inst.sg.statemem.targetpos}) 
                else
                    inst.sg:GoToState("leap_attack", {targetpos = Vector3(inst.Transform:GetWorldPosition())})
                end
            end,
        },

        State{ --This state is for the guardian belching a bunch of shadow goo out! It's a decent attack, but may provide a bit more interesting aspects later...
            name = "belch",
            tags = {"attack", "busy", "newbuild"},

            onenter = function(inst)
                inst.forcebelch = false
                UMCommonFns.RestartTimer(inst, {name = "forcebelch", time = math.random(20, 40)})
                inst.components.locomotor:Stop()
                inst.AnimState:SetBank("um_minotaur_actions")
                inst.AnimState:SetBuild("um_minotaur_actions")
                inst.AnimState:PlayAnimation("belch")
                inst.SoundEmitter:PlaySound("ancientguardian_rework/minotaur2/hurt")
            end,

            onupdate = function(inst)
                if inst.components.combat and inst.components.combat.target then
                    inst:ForceFacePoint(Vector3(inst.components.combat.target.Transform:GetWorldPosition()))
                    inst.belchtarget = inst.components.combat.target
                end
            end,

            timeline =
            { 
                TimeEvent(36*FRAMES, function(inst)
                    inst.SoundEmitter:PlaySound("ancientguardian_rework/minotaur2/bite")
                    inst.tentbelch = true
                    SetUpProjectiles(inst)
                 end),
                TimeEvent(38*FRAMES, function(inst)
                    inst.SoundEmitter:PlaySound("ancientguardian_rework/minotaur2/bite")
                    SetUpProjectiles(inst)
                 end),
                TimeEvent(40*FRAMES, function(inst)
                    inst.projectilespeed = 2
                    inst.SoundEmitter:PlaySound("ancientguardian_rework/minotaur2/bite")
                    SetUpProjectiles(inst)
                 end),
                TimeEvent(42*FRAMES, function(inst)
                    inst.tentbelch = true
                    inst.SoundEmitter:PlaySound("ancientguardian_rework/minotaur2/bite")
                    SetUpProjectiles(inst)
                 end), 
                TimeEvent(44*FRAMES, function(inst)
                    inst.SoundEmitter:PlaySound("ancientguardian_rework/minotaur2/bite")
                    SetUpProjectiles(inst)
                 end),
                TimeEvent(46*FRAMES, function(inst)
                    inst.SoundEmitter:PlaySound("ancientguardian_rework/minotaur2/bite")
                    SetUpProjectiles(inst)
                 end),
                TimeEvent(48*FRAMES, function(inst)
                    inst.SoundEmitter:PlaySound("ancientguardian_rework/minotaur2/bite")
                    SetUpProjectiles(inst)
                 end), 
                TimeEvent(50*FRAMES, function(inst)
                    inst.SoundEmitter:PlaySound("ancientguardian_rework/minotaur2/bite")
                    inst.tentbelch = true
                    SetUpProjectiles(inst)
                 end), 
            },

            onexit = function(inst)
                inst.AnimState:SetBank("rook")
                inst.belchtarget = nil
                if inst.components.health:GetPercent() > 0.6 then
                    inst.AnimState:SetBuild("rook_rhino")
                else
                    inst.AnimState:SetBuild("rook_rhino_damaged_build")
                end
            end,

            events =
            {
                EventHandler("animover", function(inst)
                    inst.sg:GoToState("idle")
                end),
            },
        },

        State{
            name = "arena_return_pre",
            tags = {"busy", "leapattack"},

            onenter = function(inst)
                inst.components.locomotor:Stop()
                inst.AnimState:PlayAnimation("jump_atk_pre",false)
                inst.sg:SetTimeout(1.5)
            end,

            ontimeout = function(inst)
                inst.sg:GoToState("arena_return")
            end,
        },

        State{
            name = "arena_return",
            tags = {"attack", "busy", "leapattack"},

            onenter = function(inst)
                inst.AnimState:PushAnimation("jump_atk_loop",false)
                inst.components.locomotor:Stop()
                
                inst.Physics:SetMotorVelOverride(0,40,0)

                inst.Physics:ClearCollisionMask()
                inst.Physics:CollidesWith(COLLISION.WORLD)
                inst.ascended = false
            end,

            onupdate = function(inst)
                if inst:IsValid() then
                    local x,y,z = inst.Transform:GetWorldPosition()
                    if inst.ascended then
                        inst.Physics:SetMotorVelOverride(0,-40,0)
                        if y < 1 then
                            inst.Transform:SetPosition(x,0,z)
                            inst.components.groundpounder:GroundPound()
                            BounceStuff(inst)
                            inst.OnChangeToObstacle(inst)
                            inst.sg:GoToState("leap_attack_pst")
                        end
                    else
                        if y > 50 then
                            if inst.spawnlocation then
                                local point = inst.spawnlocation
                                inst.Transform:SetPosition(point.x,y,point.z)
                                inst.ascended = true
                            else
                                inst:Remove()
                            end
                        end
                        inst.Physics:SetMotorVelOverride(0,40,0)
                    end
                end
            end,

            onexit = function(inst)
                if inst.components.combat and inst.components.combat.target then
                    inst.components.combat.target = nil
                end
            end,
        },
    }

    for k, v in pairs(events) do
        assert(v:is_a(EventHandler), "Non-event added in mod events table!")
        inst.events[v.name] = v
    end

    for k, v in pairs(states) do
        assert(v:is_a(State), "Non-state added in mod state table!")
        inst.states[v.name] = v
    end
end)
local env = env
GLOBAL.setfenv(1, GLOBAL)
-----------------------------------------------------------------
local STOMP_MUST_TAGS = {"_combat"}
local STOMP_CANT_TAGS = {"INLIMBO", "flight", "invisible", "notarget", "noattack", "koalefant"}

local function DoStomp(inst)
    inst.components.combat.ignorehitrange = true
    local radius = inst.components.combat:GetHitRange()
    local x, y, z = inst.Transform:GetWorldPosition()
    for i = 1, 4 do SpawnPrefab("ground_chunks_breaking").Transform:SetPosition(x, y, z) end
    for i, ent in ipairs(TheSim:FindEntities(x, y, z, radius + 3, STOMP_MUST_TAGS, STOMP_CANT_TAGS)) do
        if ent ~= inst and ent:IsValid() and not (ent.components.health and ent.components.health:IsDead())
            and inst.components.combat:CanTarget(ent) and inst:IsNear(ent, radius + ent:GetPhysicsRadius(0)) then
            inst.components.combat:DoAttack(ent)
        end
    end
    local ring = SpawnPrefab("groundpoundring_fx")
    ring.Transform:SetPosition(inst.Transform:GetWorldPosition())
    ring.Transform:SetScale(.7, .7, .7)
    inst.components.combat.ignorehitrange = nil
end

local function DisarmTarget(inst, target)
    local item = nil
    if target and target.components.inventory and not target.components.inventory:IsThiefProof() and not target:HasTag("stronggrip") then
        item = target.components.inventory:GetEquippedItem(EQUIPSLOTS.HANDS)
    end
    if item and not item:HasTag("nosteal") and item.Physics then
        target.components.inventory:DropItem(item)
        local x, y, z = item:GetPosition():Get()
        y = .1
        item.Physics:Teleport(x, y, z)
        local hp = target:GetPosition()
        local pt = inst:GetPosition()
        local vel = (hp - pt):GetNormalized()
        local speed = 5 + (math.random() * 2)
        local angle = math.atan2(vel.z, vel.x) + (math.random() * 20 - 10) * DEGREES
        item.Physics:SetVel(math.cos(angle) * speed, 10, math.sin(angle) * speed)
    end
    inst.CanDisarm = false
end

env.AddStategraphPostInit("koalefant", function(inst)
    local events =
    {
        EventHandler("um_counterattack", function(inst, data)
            if inst.components.health and not inst.components.health:IsDead()
                and not (inst.sg:HasAnyStateTag("attack", "electrocute", "um_charging") or inst.sg:HasStateTag("busy")
                and not inst.sg:HasStateTag("hit")) and data.target:IsValid() and inst:IsNear(data.target, 4) then
                if inst.um_counterattack then
                    local counterrate = TUNING.DSTU.KOALEFANT_STOMP_COUNTERATTACK
                    inst.um_counterattack = math.random(counterrate.MIN, counterrate.MAX)
                end
                inst.sg:GoToState("stomp", data.target)
            end
        end)
    }

    local attackedeventhandler = inst.events["attacked"]
    local attackedeventhandler_fn = attackedeventhandler and attackedeventhandler.fn
    if attackedeventhandler_fn then
        attackedeventhandler.fn = function(inst, data, ...)
            if inst.components.health and not inst.components.health:IsDead() and inst.sg:HasStateTag("um_charging") then
                CommonHandlers.TryElectrocuteOnAttacked(inst, data)
                return
            end
            return attackedeventhandler_fn(inst, data, ...)
        end
    end

    local attackstate = inst.states["attack"]
    local attackstate_animqueueover = attackstate and attackstate.events["animqueueover"]
    local attackstate_animqueueover_fn = attackstate_animqueueover and attackstate_animqueueover.fn
    if attackstate_animqueueover_fn then
        attackstate_animqueueover.fn = function(inst, ...)
            local combat = inst.components.combat
            if combat.target then
                local chance = math.random()
                if chance < .33 and not inst.justcharged then
                    inst.justcharged = true
                    inst.sg:GoToState("charge_start", combat.target)
                    return
                else
                    if inst.justcharged then inst.justcharged = nil end
                    if chance > .77 and inst.disarmattack and combat:CanHitTarget(combat.target) then
                        inst.sg:GoToState("disarm")
                        return
                    end
                end
            end
            if inst.justcharged then inst.justcharged = nil end
            return attackstate_animqueueover_fn(inst, ...)
        end
    end

    --[[local attackedeventhandler = inst.events["attacked"]
    if attackedeventhandler then
        local attackedeventhandler_fn = attackedeventhandler.fn
        attackedeventhandler.fn = function(inst, data, ...)
            if not (inst.components.health and inst.components.health:IsDead()) then
                if CommonHandlers.TryElectrocuteOnAttacked(inst, data) then
                    return
                elseif not inst.sg:HasAnyStateTag("attack", "busy", "electrocute", "um_charging") and math.random() > .66
                    and inst.components.combat.target and 4 > inst:GetDistanceSqToInst(inst.components.combat.target) and inst.counterattack then
                    inst.sg.mem.wantstostomp = true
                    inst.components.combat:ResetCooldown()
                    return
                end
            end
            return attackedeventhandler_fn(inst, data, ...)
        end
    end]]

    local states =
    {
        State{
            name = "charge_start",
            tags = {"um_charging", "busy"},

            onenter = function(inst, target)
                inst.sg.statemem.target = target
                inst.Physics:Stop()
                inst.components.locomotor:StopMoving()
                inst.components.combat:ResetCooldown()
                inst.AnimState:PlayAnimation("paw")
                inst.SoundEmitter:PlaySound("dontstarve/creatures/koalefant/angry")
            end,

            onupdate = function(inst)
                if inst.sg.statemem.target and inst.sg.statemem.target:IsValid() then
                    inst:ForceFacePoint(inst.sg.statemem.target:GetPosition())
                end
            end,

            timeline =
            {
                TimeEvent(5 * FRAMES, PlayFootstep),
                TimeEvent(10 * FRAMES, PlayFootstep),
            },        

            events =
            {
                EventHandler("animover", function(inst) inst.sg:GoToState("charge", inst.sg.statemem.target and inst.sg.statemem.target:IsValid() and inst.sg.statemem.target or inst.components.combat.target) end),
            },
        },
        State{
            name = "charge",
            tags = {"um_charging", "busy"},

            onenter = function(inst, target)
                inst.components.locomotor:Stop()
                inst.components.locomotor:Clear()
                inst:ClearBufferedAction()
                inst.sg.statemem.target = target
                inst.components.locomotor:RunForward()
                inst.components.locomotor:SetExternalSpeedMultiplier(inst, "um_charge", math.max(16 / inst.components.locomotor.runspeed, 1))
                inst.AnimState:PlayAnimation("run_loop", true)
            end,

            onupdate = function(inst, dt)
                if inst:IsAsleep() then
                    inst.sg:GoToState("idle")
                    return
                elseif dt > 0 then
                    local target = inst.sg.statemem.target
                    if target and target:IsValid() then
                        local combat = inst.components.combat
                        local range = combat:GetHitRange() + target:GetPhysicsRadius(0)
                        if inst:GetDistanceSqToInst(target) <= range * range then
                            combat:DoAttack(target)
                            inst.sg:GoToState("chargeattack", target)
                        end
                    end
                end
            end,

            timeline =
            {
                TimeEvent(5 * FRAMES, function(inst) SpawnPrefab("ground_chunks_breaking").Transform:SetPosition(inst.Transform:GetWorldPosition()) end),
                TimeEvent(9 * FRAMES, function(inst) SpawnPrefab("ground_chunks_breaking").Transform:SetPosition(inst.Transform:GetWorldPosition()) end),
                TimeEvent(10 * FRAMES, PlayFootstep),
                TimeEvent(14 * FRAMES, function(inst) SpawnPrefab("ground_chunks_breaking").Transform:SetPosition(inst.Transform:GetWorldPosition()) end),
                TimeEvent(15 * FRAMES, PlayFootstep),
                TimeEvent(24 * FRAMES, function(inst) SpawnPrefab("ground_chunks_breaking").Transform:SetPosition(inst.Transform:GetWorldPosition()) end),
                TimeEvent(25 * FRAMES, PlayFootstep),
                TimeEvent(29 * FRAMES, function(inst) SpawnPrefab("ground_chunks_breaking").Transform:SetPosition(inst.Transform:GetWorldPosition()) end),
                TimeEvent(30 * FRAMES, function(inst) inst.sg:GoToState("idle") end),
            },

            onexit = function(inst)
                inst.components.locomotor:RemoveExternalSpeedMultiplier(inst, "um_charge")
            end,
        },
        State{
            name = "chargeattack",
            tags = {"um_charging", "busy", "attack"},

            onenter = function(inst, target)
                inst.sg.statemem.target = target
                inst.SoundEmitter:PlaySound("dontstarve/creatures/koalefant/angry")
                inst.components.combat:StartAttack()
                inst.components.locomotor:StopMoving()
                inst.AnimState:PlayAnimation("atk")
            end,

            timeline =
            {
                TimeEvent(10 * FRAMES, function(inst) inst.components.combat:DoAttack(inst.sg.statemem.target) end),
            },

            events =
            {
                EventHandler("animover", function(inst) inst.sg:GoToState("idle") end),
            },
        },
        State{
            name = "disarm",
            tags = {"attack", "busy"},

            onenter = function(inst)
                inst.Physics:Stop()
                inst.AnimState:PlayAnimation("scare")
                inst.disarmattack = false
                inst:DoTaskInTime(20, function(inst) inst.disarmattack = true end)
            end,

            timeline =
            {
                TimeEvent(10 * FRAMES, function(inst)
                    inst.SoundEmitter:PlaySound("dontstarve/creatures/koalefant/angry")
                    if inst.components.combat.target and inst.components.combat.target.ShakeCamera then
                        inst.components.combat.target:ShakeCamera(CAMERASHAKE.FULL, .75, .01, 1.5, 40)
                    end
                end),
                TimeEvent(10 * FRAMES, function(inst) DisarmTarget(inst, inst.components.combat.target) end),
            },

            events =
            {
                EventHandler("animqueueover", function(inst) inst.sg:GoToState("idle") end),
            },
        },
        --[[State{  
            name = "stomp_pre",
            tags = {"busy", "attack"},

            onenter = function(inst)
                inst.Physics:Stop()
                inst.components.locomotor:StopMoving()
                inst.components.combat:ResetCooldown()
                inst.AnimState:PlayAnimation("stomp_pre")
                inst.SoundEmitter:PlaySound("dontstarve/creatures/koalefant/angry")
            end,

            events =
            {
                EventHandler("animover", function(inst) inst.sg:GoToState("stomp") end),
            },
        },]]
        State{
            name = "stomp",
            tags = {"attack", "busy", "noelectrocute"},

            onenter = function(inst, target)
                inst.sg.statemem.target = target
                inst.SoundEmitter:PlaySound("dontstarve/creatures/koalefant/angry")
                inst.components.combat:StartAttack()
                inst.components.locomotor:StopMoving()
                inst.AnimState:PlayAnimation("stompatk", false)
            end,

            timeline =
            {
                TimeEvent(36 * FRAMES, DoStomp),
            },

            events =
            {
                EventHandler("animqueueover", function(inst)
                    inst.components.combat:ResetCooldown()
                    inst.sg:GoToState("idle")
                end),
            },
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
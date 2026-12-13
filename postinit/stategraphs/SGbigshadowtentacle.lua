local env = env
GLOBAL.setfenv(1, GLOBAL)
-----------------------------------------------------------------
env.AddStategraphPostInit("bigshadowtentacle", function(inst)
    local attackstate = inst.states["attack"]
    local attackstate_animqueueover = attackstate and attackstate.events["animqueueover"]
    if attackstate_animqueueover then
        attackstate_animqueueover.fn = function(inst, ...)
            inst.sg:GoToState("attack_post")
        end
    end
end)
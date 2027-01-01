local env = env
GLOBAL.setfenv(1, GLOBAL)
-----------------------------------------------------------------
do
    env.AddSimPostInit(function()
        SetSharedLootTable("catcoon",
        {
            {"meat", 1},
            {"coontail", 1},
        })
    end)

    local _RetargetFn
    local function RetargetFn(inst, ...)
        local ret = _RetargetFn and _RetargetFn(inst, ...)
        return inst.um_hitlist and FindEntity(inst, TUNING.CATCOON_TARGET_DIST, function(guy)
                return guy.userid and inst.um_hitlist[guy.userid] and inst.components.combat:CanTarget(guy)
            end) or ret
    end

    local _OnSave
    local function OnSave(inst, data, ...)
        data.um_hitlist = inst.um_hitlist and next(inst.um_hitlist) and inst.um_hitlist or nil
        return _OnSave and _OnSave(inst, data, ...)
    end

    local _OnLoad
    local function OnLoad(inst, data, ...)
        if data and data.um_hitlist then inst.um_hitlist = data.um_hitlist end
        return _OnLoad and _OnLoad(inst, data, ...)
    end

    local function OnAttackOther(inst, data)
        if data.target:HasTag("raidrat") and not data.target.components.health:IsDead() then
            data.target.components.health:Kill()
        end
    end

    local function OnAttacked(inst, data)
        local attacker = data and data.attacker
        if attacker and attacker.userid and not inst.um_hitlist[attacker.userid] then
            inst.um_hitlist[attacker.userid] = true
        end
        --[[if attacker and inst.um_counterattack then
            inst.um_counterattack = math.max(inst.um_counterattack - 1, 0)
            if inst.um_counterattack == 0 then
                inst:PushEvent("um_counterattack", {target = attacker})
            end
        end]]
    end

    local function OnStartFollowing(inst, data)
        local leader = data and data.leader
        local userid = leader and leader.userid
        if userid then
            if inst.um_hitlist and inst.um_hitlist[userid] then
                inst.um_hitlist[userid] = nil
            end
            local home = inst.components.homeseeker and inst.components.homeseeker:GetHome()
            if home and home.um_hitlist and home.um_hitlist[userid] then
                home.um_hitlist[userid] = nil
            end
        end
    end

    env.AddPrefabPostInit("catcoon", function(inst)
        if not TheWorld.ismastersim then return end

        --inst.um_counterattack = 3
        inst.um_hitlist = {}

        local health = inst.components.health
        if health then
            health:SetMaxHealth(TUNING.DSTU.MONSTER_CATCOON_HEALTH_CHANGE)
        end

        local combat = inst.components.combat
        if combat then
            combat:SetRange(TUNING.CATCOON_ATTACK_RANGE / 1.5) --Lower the range
            combat:SetAttackPeriod(TUNING.CATCOON_ATTACK_PERIOD / 1.5) --Make it attack faster to compensate
            if not _RetargetFn then
                _RetargetFn = combat.targetfn
            end
            combat:SetRetargetFunction(combat.retargetperiod, RetargetFn)
        end

        inst:ListenForEvent("onattackother", OnAttackOther)
        inst:ListenForEvent("attacked", OnAttacked)
        inst:ListenForEvent("startfollowing", OnStartFollowing)

        if not _OnSave then
            _OnSave = inst.OnSave
        end
        inst.OnSave = OnSave
        if not _OnLoad then
            _OnLoad = inst.OnLoad
        end
        inst.OnLoad = OnLoad
    end)
end

do
    local _OnSpawned
    local function OnSpawned(inst, child, ...)
        if inst.um_hitlist then child.um_hitlist = inst.um_hitlist end
        return _OnSpawned and _OnSpawned(inst, child, ...)
    end

    local _OnChildKilled
    local function OnChildKilled(inst, child, ...)
        if inst.lives_left <= 0 and inst.um_hitlist and next(inst.um_hitlist) then
            inst.um_hitlist = {}
        else
            if child.um_hitlist then inst.um_hitlist = child.um_hitlist end
        end
        return _OnChildKilled and _OnChildKilled(inst, child, ...)
    end

    local _OnSave
    local function OnSave(inst, data, ...)
        data.um_hitlist = inst.um_hitlist and next(inst.um_hitlist) and inst.um_hitlist or nil
        return _OnSave and _OnSave(inst, data, ...)
    end

    local _OnLoad
    local function OnLoad(inst, data, ...)
        if data and data.um_hitlist then inst.um_hitlist = data.um_hitlist end
        return _OnLoad and _OnLoad(inst, data, ...)
    end

    env.AddPrefabPostInit("catcoonden", function(inst)
        if not TheWorld.ismastersim then return end

        inst.um_hitlist = {}

        TheWorld.totalcatcoondens = (TheWorld.totalcatcoondens or 0) + 1

        local childspawner = inst.components.childspawner
        if childspawner then
            childspawner:SetRegenPeriod(2.5 * TUNING.CATCOONDEN_REGEN_TIME) -- Catcoons are now reasonably common, they don't need a super fast regen time
            if not _OnSpawned then
                _OnSpawned = childspawner.onspawned
            end
            childspawner:SetSpawnedFn(OnSpawned)
            if not _OnChildKilled then
                _OnChildKilled = childspawner.onchildkilledfn
            end
            childspawner:SetOnChildKilledFn(OnChildKilled)
        end

        if not _OnSave then
            _OnSave = inst.OnSave
        end
        inst.OnSave = OnSave
        if not _OnLoad then
            _OnLoad = inst.OnLoad
        end
        inst.OnLoad = OnLoad
    end)
end
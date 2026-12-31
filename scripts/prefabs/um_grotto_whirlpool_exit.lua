local function StartTravelSound(inst, doer)
    inst.SoundEmitter:PlaySound("dontstarve/cave/tentapiller_hole_enter") -- FIXME(JBK): rifts6 sounds
    doer:PushEvent("wormholetravel", WORMHOLETYPE.VAULTLOBBYEXIT) --Event for playing local travel sound
end

local function OnActivate(inst, doer)
    if doer:HasTag("player") then
        if doer.components.talker ~= nil then
            doer.components.talker:ShutUp()
        end
        --Sounds are triggered in player's stategraph
    elseif inst.SoundEmitter ~= nil then
        inst.SoundEmitter:PlaySound("dontstarve/cave/tentapiller_hole_enter") -- FIXME(JBK): rifts6 sounds
    end
end

local function SetExitTarget(inst, targetinst)
    local oldtarget = inst.components.teleporter:GetTarget()
    if oldtarget then
        inst:RemoveEventCallback("onremove", inst._exittarget_onremove, targetinst)
    end

    inst.components.teleporter:Target(targetinst)
    if not targetinst then
        inst.components.teleporter:SetEnabled(false)
        return
    end

    inst.components.teleporter:SetEnabled(true)
    inst:ListenForEvent("onremove", inst._exittarget_onremove, targetinst)
end

local function FindWaterFallLink(inst) -- There might be some way to make it remember... It doesn't seem like vault_lobby_exit is told where its drop is anywhere though...
    local drop
    TheNet:Announce("looking for link")
    if inst.components.teleporter and not inst.components.teleporter:GetTarget() then
        for i,v in pairs(Ents) do
            if v.prefab == "um_grotto_whirlpool_drop" then
                drop = v
            end
        end
        TheNet:Announce("found link")
        SetExitTarget(inst,drop)
    end
end

local function fnwhirlpool()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddMiniMapEntity()
    inst.entity:AddNetwork()

    inst:AddTag("groundhole")
    inst:AddTag("blocker")

    inst.entity:AddPhysics()
    inst.Physics:SetMass(0)

    inst.AnimState:SetBuild("whirlbigportal")
    inst.AnimState:SetBank("whirlbigportal")
    
    inst.SoundEmitter:PlaySound("rifts6/whirlpool/whirlpool_LP", "wave")
    inst.SoundEmitter:SetParameter("wave", "size", 0.25)
    inst.AnimState:PlayAnimation("open_loop", true)

    inst.AnimState:SetOrientation(ANIM_ORIENTATION.OnGround)
    inst.AnimState:SetLayer(LAYER_WORLD_BACKGROUND)
    inst.AnimState:SetSortOrder(2)

    inst.MiniMapEntity:SetIcon("vault_lobby_exit.png")

    --inst.Transform:SetEightFaced()

    inst:SetDeploySmartRadius(3)

    inst.scrapbook_proxy = "um_grotto_whirlpool_exit"

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst.scrapbook_facing = FACING_LEFT

    inst:AddComponent("inspectable")

    local teleporter = inst:AddComponent("teleporter")
    teleporter.onActivate = OnActivate
    teleporter.overrideteleportarrivestate = "abyss_drop"
    teleporter.offset = 3
    teleporter:SetEnabled(true)
    inst.StartTravelSound = StartTravelSound
    inst:ListenForEvent("starttravelsound", inst.StartTravelSound) -- triggered by player stategraph

    inst.SetExitTarget = SetExitTarget
    inst._exittarget_onremove = function()
        inst:SetExitTarget(nil)
    end

    inst:DoTaskInTime(1,FindWaterFallLink) -- After Worldgen, link the drop to the waterfall


    inst.Transform:SetScale(0.5,0.5,0.5)
    return inst
end

local function makewaterfall(proxy)
    if not proxy then
        return nil
    end

    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    --[[Non-networked entity]]

    local parent = proxy.entity:GetParent()
    if parent ~= nil then
        inst.entity:SetParent(parent.entity)
    end

    inst:AddTag("FX")
    inst:AddTag("NOCLICK")

    inst.entity:SetCanSleep(false)
    inst.persists = false

    inst.Transform:SetFromProxy(proxy.GUID)

    inst.AnimState:SetBuild("bigwaterfall")
    inst.AnimState:SetBank("bigwaterfall")
    inst.AnimState:PlayAnimation("idle", true)

    proxy:ListenForEvent("onremove", function() inst:Remove() end)

    return inst
end
local function makebigmist(proxy)
    if not proxy then
        return nil
    end

    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddFollower()
    --[[Non-networked entity]]

    local parent = proxy.entity:GetParent()
    if parent ~= nil then
        inst.entity:SetParent(parent.entity)
    end

    inst:AddTag("FX")
    inst:AddTag("NOCLICK")

    inst.entity:SetCanSleep(false)
    inst.persists = false

    inst.Transform:SetFromProxy(proxy.GUID)
    inst.Follower:SetOffset(0, 5, 0)

    inst.AnimState:SetBuild("moonglass_bigwaterfall_steam")
    inst.AnimState:SetBank("moonglass_bigwaterfall_steam")
    inst.AnimState:PlayAnimation("steam_small"..math.random(1,2), true)
    inst.AnimState:SetFinalOffset(2)

    proxy:ListenForEvent("onremove", function() inst:Remove() end)

    return inst
end

local function register_pool(inst)
    TheWorld:PushEvent("ms_registergrottopool", {pool = inst, small = false})
end

local function initclientfx(inst)
    makewaterfall(inst)
    makebigmist(inst)
    register_pool(inst)
end

local function fndrop()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddMiniMapEntity()
    inst.entity:AddNetwork()

    inst.MiniMapEntity:SetIcon("oceanwhirlbigportalexit.png")

    if not TheNet:IsDedicated() then
        inst:DoTaskInTime(0, initclientfx)
    end

    inst.entity:SetPristine()
    if not TheWorld.ismastersim then
        return inst
    end

    local teleporter = inst:AddComponent("teleporter")
    teleporter.overrideteleportarrivestate = "abyss_drop"
    teleporter.offset = 3
    teleporter:SetEnabled(true)

    inst.scrapbook_anim = "big_idle"

    inst:AddComponent("inspectable")

    return inst
end

return Prefab("um_grotto_whirlpool_exit", fnwhirlpool),
Prefab("um_grotto_whirlpool_drop",fndrop)
require "prefabutil"

local assets = {
    Asset("ANIM", "anim/wixie_wardrobe.zip"),
}

local prefabs = {
    "collapse_big",
}

local function OnActivate(inst, doer)
    if not inst.AnimState:IsCurrentAnimation("active") then
        inst.AnimState:PlayAnimation("hit")
        inst.AnimState:PushAnimation("closed", false)
        inst.SoundEmitter:PlaySound("dontstarve/common/wardrobe_hit")
    end

    inst.components.activatable.inactive = true
end

local function AbleToAcceptTest(inst, item, giver)
    local clock = TheSim:FindFirstEntityWithTag("wixie_clock")
    return not inst.um_shadowheart and clock and not clock:HasTag("um_wixieclockdisabled") and item:HasTag("shadowheart")
end

local function GiveShadowHeart(inst, heart)
    if heart then
        local shadowheart = SpawnPrefab(heart)
        shadowheart.Transform:SetPosition(inst.Transform:GetWorldPosition())
        if shadowheart.sg and shadowheart.sg:HasState("stunned") then shadowheart.sg:GoToState("stunned", GetRandomWithVariance(10, 1)) end
        Launch2(shadowheart, inst, 2, 0, 1, .5)
    end
end

local function ItemGet(inst, giver, item)
    local clock = TheSim:FindFirstEntityWithTag("wixie_clock")
    if clock then
        inst.um_shadowheart = item.prefab
        inst:PushEvent("um_startshadowwixie", {clock = clock})
    else
        inst:GiveShadowHeart(item.prefab)
    end
end

local function OnSave(inst, data)
    data.um_shadowheart = inst.um_shadowheart
end

local function OnLoad(inst, data)
    if data and data.um_shadowheart then
        inst:GiveShadowHeart(data.um_shadowheart)
    end
end

local function ShutterAndShake(inst)
    inst.AnimState:PlayAnimation("active")
    inst.AnimState:PushAnimation("closed", false)
    inst.SoundEmitter:PlaySound("dontstarve/common/wardrobe_active")
end

local function SpawnHer(inst, doer)
    inst.AnimState:PlayAnimation("active")
    inst.AnimState:PushAnimation("closed", false)
    inst.SoundEmitter:PlaySound("dontstarve/common/wardrobe_active")

    inst.Light:Enable(true)

    inst:DoTaskInTime(20 * FRAMES, function()
        local shadowwixie = SpawnPrefab("shadow_wixie")
        shadowwixie:AddTag("puzzlespawn")
        shadowwixie.Transform:SetPosition(inst.Transform:GetWorldPosition())
    end)
end

local function StartShadowWixie(inst, data)
    --local nearbyplayers = TheSim:FindEntities(x, y, z, 30, {"player"})
    --if nearbyplayers and #nearbyplayers == #AllPlayers then
        local clock = data and data.clock
        if not (clock and not clock:HasTag("um_wixieclockdisabled")) then return end
        --print("ding dong the witch is dead")
        for i = 1, 8 do
            inst:DoTaskInTime((i * 3) - 3, function()
                local dusktime = 16 - ((i - 1) * 2)
                local nighttime = ((i - 1) * 2)
                if i == 8 then
                    inst:PushEvent("spawn_shadow_wix")
                    TheWorld:PushEvent("ms_setclocksegs", {day = 0, dusk = 0, night = 16})
                else
                    inst:PushEvent("wixie_wardrobe_shutter")
                    TheWorld:PushEvent("ms_setclocksegs", {day = 0, dusk = dusktime, night = nighttime})
                end
                if clock:IsValid() then
                    local sound = 9 - i
                    clock.SoundEmitter:PlaySound("UCSounds/wixie_clock/"..sound)
                end
            end)
        end
        clock.final_code_ready = nil
        clock:AddTag("um_wixieclockdisabled")
        clock.components.timer:StartTimer("reset_use", TUNING.TOTAL_DAY_TIME * 20)
        TheNet:SystemMessage("The time has come...")
    --[[else
        TheNet:SystemMessage("All must be gathered before you can proceed...")
    end]]
end

local function ShadowWixieLeave(inst)
    if inst.um_shadowheart then
        inst:GiveShadowHeart(inst.um_shadowheart)
        inst.um_shadowheart = nil
    end
end

local function GetActivateVerb(inst)
    return "OPEN"
end

local dirs = {
    N = 135, 
    NE = 180, 
    E = -135, 
    SE = -90,
    S = -45,
    SW = 0,
    W = 45,
    NW = 90
}

local function CheckAngle(inst, target)
    if target then
        local x, y, z = target.Transform:GetWorldPosition()
        local heading = inst:GetAngleToPoint(x, y, z)
        local dir, closest_diff = nil, nil

        for k,v in pairs(dirs) do
            local diff = math.abs(anglediff(heading, v))
            if not dir or diff < closest_diff then
                dir, closest_diff = k, diff
            end
        end

        return dir
    end
    return nil
end

local function GetAngles(inst)
    local beequeen = TheSim:FindFirstEntityWithTag("custom_beequeenhive_tag")
    local widowspawner = TheSim:FindFirstEntityWithTag("widowweb")
    local oasis = TheSim:FindFirstEntityWithTag("custom_oasis_tag")

    inst.beequeen = CheckAngle(inst, beequeen)
    inst.widowspawner = CheckAngle(inst, widowspawner)
    inst.oasis = CheckAngle(inst, oasis)

    if not inst.beequeen or not inst.widowspawner or not inst.oasis then
        inst:DoTaskInTime(5, GetAngles)
    end
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddLight()
    inst.entity:AddSoundEmitter()
    inst.entity:AddMiniMapEntity()
    inst.entity:AddNetwork()

    inst:SetPhysicsRadiusOverride(.8)
    MakeObstaclePhysics(inst, inst.physicsradiusoverride)

    inst.Light:SetRadius(15)
    inst.Light:SetFalloff(.9)
    inst.Light:SetIntensity(0.65)
    inst.Light:SetColour(200 / 255, 140 / 255, 140 / 255)
    inst.Light:Enable(false)

    inst.AnimState:SetBank("wardrobe")
    inst.AnimState:SetBuild("wixie_wardrobe")
    inst.AnimState:PlayAnimation("closed")

    inst.MiniMapEntity:SetIcon("wardrobe.png")

    inst.GetActivateVerb = GetActivateVerb

    inst:AddTag("trader")
    inst:AddTag("alltrader")
    inst:AddTag("wixie_wardrobe")

    MakeSnowCoveredPristine(inst)

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("inspectable")

    inst:AddComponent("activatable")
    inst.components.activatable.OnActivate = OnActivate
    inst.components.activatable.inactive = true
    inst.components.activatable.quickaction = true
    inst.components.activatable.standingaction = true

    inst:AddComponent("trader")
    inst.components.trader:SetAbleToAcceptTest(AbleToAcceptTest)
    inst.components.trader:SetOnAccept(ItemGet)
    inst.components.trader.acceptnontradable = true

    MakeSnowCovered(inst)

    inst.OnSave = OnSave
    inst.OnLoad = OnLoad
    inst.GiveShadowHeart = GiveShadowHeart

    inst:ListenForEvent("wixie_wardrobe_shutter", OnActivate)
    inst:ListenForEvent("wixie_wardrobe_shake", ShutterAndShake)
    inst:ListenForEvent("spawn_shadow_wix", SpawnHer)
    inst:ListenForEvent("um_startshadowwixie", StartShadowWixie)
    inst:ListenForEvent("um_shadowwixieleave", ShadowWixieLeave)

    inst:DoTaskInTime(5, GetAngles)

    inst:WatchWorldState("cycles", function() inst.Light:Enable(false) end)

    return inst
end

return Prefab("wixie_wardrobe", fn, assets, prefabs)
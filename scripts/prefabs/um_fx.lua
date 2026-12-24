local function PlaySound(inst, sound, taskid)
    inst["_soundtask"..tostring(taskid)] = nil
    inst.SoundEmitter:PlaySound(sound)
end

local function DoStartLocalFx(proxy, t)
    local inst = CreateEntity()

    inst.entity:SetCanSleep(false)
    inst.persists = false

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()

    if t.nameoverride or t.description then
        inst:AddComponent("inspectable")
        inst.name = t.nameoverride
        inst.components.inspectable.nameoverride = t.nameoverride
        inst.components.inspectable.descriptionfn = t.description
    else
        inst:AddTag("FX")
    end

    local parent = proxy.entity:GetParent()
    if parent then
        inst.entity:SetParent(parent.entity)
    end

    inst.Transform:SetFromProxy(proxy.GUID)

    if t.autorotate and parent then
        inst.Transform:SetRotation(parent.Transform:GetRotation())
    end

    if t.sound then
        local delay = t.sounddelay or 0
        if delay > 0 then
            inst._soundtask1 =
                t.update_while_paused and
                inst:DoStaticTaskInTime(delay, PlaySound, t.sound, 1) or
                inst:DoTaskInTime(delay, PlaySound, t.sound, 1)
        else
            inst.SoundEmitter:PlaySound(t.sound)
        end
    end

    if t.sound2 then
        local delay = t.sounddelay2 or 0
        if delay > 0 then
            inst._soundtask2 =
                t.update_while_paused and
                inst:DoStaticTaskInTime(delay, PlaySound, t.sound2, 2) or
                inst:DoTaskInTime(delay, PlaySound, t.sound2, 2)
        else
            inst.SoundEmitter:PlaySound(t.sound2)
        end
    end

    inst.AnimState:SetBuild(t.build)
    inst.AnimState:SetBankAndPlayAnimation(t.bank, FunctionOrValue(t.anim)) -- THIS IS A CLIENT SIDE FUNCTION
    inst.AnimState:AnimateWhilePaused(t.update_while_paused or false)
    if t.tint then
        inst.AnimState:SetMultColour(t.tint.x, t.tint.y, t.tint.z, t.tintalpha or 1)
    else
        inst.AnimState:SetMultColour(1, 1, 1, t.tintalpha or 1)
    end
    if t.transform then
        inst.AnimState:SetScale(t.transform:Get())
    end
    if t.bloom then
        inst.AnimState:SetBloomEffectHandle("shaders/anim.ksh")
    end

    inst:ListenForEvent(t.animqueue and "animqueueover" or "animover", inst.Remove)

    if t.fn then
        if t.fntime then
            inst._fntask =
                t.update_while_paused and
                inst:DoStaticTaskInTime(t.fntime, t.fn, proxy) or
                inst:DoTaskInTime(t.fntime, t.fn, proxy)
        else
            t.fn(inst, proxy)
        end
    end

    return inst
end

local function MakeFx(t)
    local assets
    if t.build_is_skin then
        assets = {
            Asset("DYNAMIC_ANIM", "anim/dynamic/"..t.build..".zip"),
            Asset("PKGREF", "anim/dynamic/"..t.build..".dyn"),
        }
    else
        assets = {
            Asset("ANIM", "anim/"..t.build..".zip", t.renderpath),
        }
    end

    local function fn()
        local inst = CreateEntity()

        inst.entity:AddTransform()
        inst.entity:AddNetwork()

        inst:AddTag("FX")
        inst:AddTag("nointerpolate")

        --Dedicated server does not need to spawn the local fx
        if not TheNet:IsDedicated() then
            --Delay one frame so that we are positioned properly before starting the effect
            --or in case we are about to be removed
            inst._inittask =
                t.update_while_paused and
                inst:DoStaticTaskInTime(0, DoStartLocalFx, t) or
                inst:DoTaskInTime(0, DoStartLocalFx, t)
        end

        if t.twofaced then
            inst.Transform:SetTwoFaced()
        elseif t.eightfaced then
            inst.Transform:SetEightFaced()
        elseif t.sixfaced then
            inst.Transform:SetSixFaced()
        elseif t.nofaced then
            inst.Transform:SetNoFaced()
        else
            inst.Transform:SetFourFaced()
        end

        if TheWorld.ismastersim then
            inst:DoTaskInTime(1, inst.Remove)
        end

        inst.entity:SetPristine()

        inst.persists = false

        return inst
    end

    return Prefab(t.name, fn, assets)
end

local prefs = {}

for k, v in pairs(require("um_fx")) do
    table.insert(prefs, MakeFx(v))
end

return unpack(prefs)
local assets = {
    Asset("ANIM", "anim/um_spidergoo.zip"),
}

-- AXE This is an FX prefab for when Hooded Widow is chewing spiders.

local no_slow = { "INLIMBO", "notarget", "playerghost", "wall", "shadow", "shadowchesspiece", "trap" }
local no_slow_players = ConcatArrays({ "companion", "abigail", "shadowminion", "player" }, no_slow)
local function ApplySlows(inst)
    local x, y, z = inst.Transform:GetWorldPosition()
    local ents = TheSim:FindEntities(x, y, z, 3, { "_combat" }, inst.playermade and no_slow_players or no_slow)
    for i, v in ipairs(ents) do
        local debuffkey = inst.prefab
        if v.components.locomotor and not v.um_spidergutslowtask then
            v.components.locomotor:SetExternalSpeedMultiplier(v, debuffkey, .5)
            v.um_spidergutslowtask = v:DoPeriodicTask(1, function(guy, playermade)
                if not FindEntity(guy, 3, function(ent) return (playermade or not ent.playermade) and ent.prefab == "um_goo_spider" end) then
                    if guy.components.locomotor then
                        guy.components.locomotor:RemoveExternalSpeedMultiplier(guy, debuffkey)
                    end
                    if guy.um_spidergutslowtask then
                        guy.um_spidergutslowtask:Cancel()
                        guy.um_spidergutslowtask = nil
                    end
                end
            end, nil, inst.playermade)
        end
    end
end

local function BecomeFloor(inst)
    local floorgoo = SpawnPrefab("um_goo_spider_ground")
    floorgoo.Transform:SetPosition(inst.Transform:GetWorldPosition())
    inst:Remove()  
end

local function fn_explosion()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst.Transform:SetScale(1.5, 1.5, 1.5)
    inst.AnimState:SetBank("um_spidergoo")
    inst.AnimState:SetBuild("um_spidergoo")
    inst.AnimState:PlayAnimation("explode", false)

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:DoTaskInTime(13*FRAMES,BecomeFloor)
    inst.persists = false

    return inst
end

local function fn_ground()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst.Transform:SetScale(1.5, 1.5, 1.5)
    inst.AnimState:SetBank("um_spidergoo")
    inst.AnimState:SetBuild("um_spidergoo")
    inst.AnimState:SetOrientation(ANIM_ORIENTATION.OnGround)
    inst.AnimState:SetLayer(LAYER_BACKGROUND)
    inst.AnimState:SetSortOrder(3)
    inst.AnimState:PlayAnimation("pre_idle",false)
    inst.AnimState:PushAnimation("idle",false)

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:ListenForEvent("animqueueover", function(inst)
        inst:Remove()
    end)

    inst.persists = false
    inst:DoPeriodicTask(.5, ApplySlows)
    inst.Transform:SetRotation(math.random(0,360))
    
    return inst
end


return Prefab("um_goo_spider", fn_explosion,assets),
Prefab("um_goo_spider_ground",fn_ground,assets)
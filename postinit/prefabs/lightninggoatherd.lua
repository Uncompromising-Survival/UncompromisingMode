local env = env
GLOBAL.setfenv(1, GLOBAL)
-----------------------------------------------------------------
local ALPHA_LIGHTNINGGOAT_SPAWN_DELAY = 240 + math.random(240)

local function TrySpawnAlpha(inst, data)
    if data.name == "spawn_alpha" then
        if not inst:IsAsleep() then
            inst.components.timer:StartTimer("spawn_alpha", ALPHA_LIGHTNINGGOAT_SPAWN_DELAY)
            return
        end

        for i, v in pairs(inst.components.herd.members) do
            if i:HasTag("alpha_goat") then
                inst.components.timer:StartTimer("spawn_alpha", ALPHA_LIGHTNINGGOAT_SPAWN_DELAY)
                return
            end
        end

        local members = shuffledKeys(inst.components.herd.members)
        for k, member in ipairs(members) do
            if member.prefab == "lightninggoat" and member:IsAsleep() then
                inst.components.herd:AddMember(ReplacePrefab(member, "alpha_lightninggoat"))
                return
            end
        end
    end
end

local function NotHasAlphaStartTimer(inst)
    for i, v in pairs(inst.components.herd.members) do
        if i:HasTag("alpha_goat") then
            return
        end
    end

    local timer = inst.components.timer
    if timer and not timer:TimerExists("spawn_alpha") then
        timer:StartTimer("spawn_alpha", ALPHA_LIGHTNINGGOAT_SPAWN_DELAY)
    end
end

local _AddMember
local function AddMember(inst, member, ...)
    local ret = _AddMember and _AddMember(inst, member, ...)
    if inst.components.herd:IsFull() and not (member and member:HasTag("alpha_goat")) then
        NotHasAlphaStartTimer(inst)
    end
    return ret
end

env.AddPrefabPostInit("lightninggoatherd", function(inst)
    if not TheWorld.ismastersim then return end

    local timer = inst.components.timer or inst:AddComponent("timer")
    inst:ListenForEvent("timerdone", TrySpawnAlpha)

    local herd = inst.components.herd
    if herd then
        if not _AddMember then
            _AddMember = herd.addmember
        end
        herd:SetAddMemberFn(AddMember)
    end
end)
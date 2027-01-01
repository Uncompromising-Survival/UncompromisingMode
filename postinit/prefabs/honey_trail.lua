local env = env
GLOBAL.setfenv(1, GLOBAL)
-----------------------------------------------------------------
-- Add washable compatibility with honey

local honeys = {"honey_trail"}
if KnownModIndex:IsModEnabled("workshop-1289779251") then
    table.insert(honeys, "cherry_honey_trail")
end

local function OnWashAway(inst, fast)
    if not inst.um_fading then
        inst.um_fading = true
        inst.AnimState:PlayAnimation(inst.trailname.."_pre")
        inst.duration = 0
        inst:PushEvent("animover") -- Probably causes knock-ons.
    end
end

for _, honey in ipairs(honeys) do
    env.AddPrefabPostInit(honey, function(inst)
        inst:AddTag("canpourwateron")
        inst:AddTag("um_washable_goo")
        if inst:HasTag("FX") then inst:RemoveTag("FX") end

        if not TheWorld.ismastersim then return end

        inst.UMOnWashAway = OnWashAway
    end)
end
local OLD_TO_NEW_PREFABS = {
    glacialhound_icespike = "um_glacialhound_icespike",
    giant_tree = "um_giant_tree",
    giant_tree_infested = "um_giant_tree_infested",
    extracanopyspawner = "um_extracanopyspawner"
}

local rets = {}

for old, new in pairs(OLD_TO_NEW_PREFABS) do
    local assets = Prefabs[new].assets
    local prefabs = Prefabs[new].deps

    local function fn()
        local inst = Prefabs[new].fn(TheSim)

        inst:SetPrefabName(new)

        return inst
    end

    table.insert(rets, Prefab(old, fn, assets, prefabs))
end

return unpack(rets)
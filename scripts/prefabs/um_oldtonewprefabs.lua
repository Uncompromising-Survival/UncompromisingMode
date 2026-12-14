local OLD_PREFABS = {
    old_prefab_name = "new_prefab_name",
}

local rets = {}

for old, new in pairs(OLD_PREFABS) do
    local assets = Prefabs[new].assets
    local prefabs = Prefabs[new].deps

    local function fn()
        local inst = SpawnPrefab(new)

        inst:SetPrefabName(new)

        return inst
    end

    table.insert(rets, Prefab(old, fn, assets, prefabs))
end

return unpack(rets)
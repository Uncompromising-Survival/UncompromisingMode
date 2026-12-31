----------------------------------------------------------------------------------------------------------
-- Remove thermal stone sewing
-- Relevant: heatrock.lua
----------------------------------------------------------------------------------------------------------
--[[
local function DoSewing(self, target, doer)
    if self ~= nil and self.inst ~= nil then
        local _OldDoSewing = self.DoSewing

        self.DoSewing = function(self, target, doer)
            if target ~= nil and not target:HasTag("heatrock") then --<< Check for thermal
                _OldDoSewing(self, target, doer)
            end
        end
    end
end
AddComponentPostInit("sewing", DoSewing)
--TODO thermal stone stacking
--]]

-------------Torches only smolder objects now---------------
local _OldLightAction = GLOBAL.ACTIONS.LIGHT.fn
if UM_CONFIG.WINTER_BURNING then
    GLOBAL.ACTIONS.LIGHT.fn = function(act)
        if act.invobject ~= nil and act.invobject.components.lighter ~= nil then
            if GLOBAL.TheWorld.state.season == "winter" and not act.doer:HasTag("pyromaniac") and act.target.components.burnable
                and not GLOBAL:IsIslandOrVolcanoWorld() then
                if act.invobject.components.fueled then
                    act.invobject.components.fueled:DoDelta(-5, act.doer) --Hornet: Made it take fuel away because.... The snow and cold takes some of the fire? probably will change
                end
                act.target.components.burnable:StartWildfire()
                return true
            else
                return _OldLightAction(act)
            end
        end
    end
end

local env = env
GLOBAL.setfenv(1, GLOBAL)

local function GenerateBiomes()
    if TheWorld.state.isspring then
        TheWorld.components.um_areahandler:FullGenerate()
    end
end

local function GenerateInactiveBiomes()
    if TheWorld.components.um_areahandler ~= nil then
        TheWorld.components.um_areahandler:GenerateInactiveBiomes()
    end
end

-----------------------------------------------------------------
env.AddPrefabPostInit("cave", function(inst)
    if not TheWorld.ismastersim then
        return
    end
    inst:AddComponent("um_guano_rain")
    inst:AddComponent("um_tilelogger")
    inst:AddComponent("um_mcrusk_manager")
    
    --inst:AddComponent("um_tentacle_repopulator") -- Causes lag, needs to be looked into. See postinit/prefabs/forest.lua for another version.
    --inst:AddComponent("um_poofshroom_repopulator")
    -- if TUNING.DSTU.CAVECLOPS then
    -- inst:AddComponent("cavedeerclopsspawner")
    -- end
    -- inst:AddComponent("randomnighteventscaves")
    -- inst:AddComponent("ratacombs_junk_manager")

    -- inst:AddComponent("um_stormspawner")

    -- inst:DoTaskInTime(0, function(inst)
    -- if TestForIA() then
    -- inst:RemoveComponent("cavedeerclopsspawner")
    -- inst:RemoveComponent("randomnighteventscaves")
    -- inst:RemoveComponent("ratacombs_junk_manager")
    -- end
    -- end)
    inst:AddComponent("um_magmamanager")

    inst:DoTaskInTime(.1, function(inst)
        inst.components.um_magmamanager:Init(inst.components.um_tilelogger.Magma)

        for _, pos in ipairs(inst.components.um_tilelogger.OceanCoastal) do
            local tile_x, tile_z = TheWorld.Map:GetTileCoordsAtPoint(pos.x, 0, pos.z)
            TheWorld.Map:SetTile(tile_x, tile_z, WORLD_TILES.IMPASSABLE)
        end
    end)
end)

env.AddPrefabPostInit("forest", function(inst)
    if not TheWorld.ismastersim then
        return
    end


    --inst:AddComponent("toadrain")
    --inst:AddComponent("hayfever_tracker")
    inst:AddComponent("firefallwarning")
    inst:AddComponent("pollenmitedenspawner")
    -- inst:AddComponent("randomnightevents")

    if env.GetModConfigData("nightterrors") then
        inst:AddComponent("um_nightterrors")
    end
    inst:AddComponent("um_miasmamanager")

    inst:AddComponent("um_areahandler")
    --inst:AddComponent("horriblenightmanager")
    inst:AddComponent("um_tilelogger")
    inst:AddComponent("um_ocupusappearinator")
    --inst:AddComponent("um_tentacle_repopulator") -- Causes lag, needs to be looked into. See postinit/prefabs/forest.lua for another version.
    --inst:AddComponent("um_pestilencecontroller")
    --if TUNING.DSTU.GOOSE_SETTING == "ROG" or TUNING.DSTU.GOOSE_SETTING == "BOTH" then
    --inst:AddComponent("gmoosespawner")
    --end

    if UM_CONFIG.WILTFLY then
        inst:AddComponent("mock_dragonflyspawner")
    end

    --halted biome spawning until UTW.
    --inst:WatchWorldState("isspring", GenerateBiomes)
    --inst:WatchWorldState("issummer", GenerateInactiveBiomes)

    --inst:DoTaskInTime(TUNING.TOTAL_DAY_TIME/2, GenerateInactiveBiomes)

    if UM_CONFIG.SNOWSTORMS then
        --inst:AddComponent("snowstorminitiator")
        inst:AddComponent("um_snow_stormspawner")
    end

    inst:AddComponent("um_snowstormmanager")

    if UM_CONFIG.HEATWAVES then
        inst:AddComponent("um_heatwaves")
    end

    if UM_CONFIG.UM_STORMS then
        inst:AddComponent("um_stormspawner")
    end
end)

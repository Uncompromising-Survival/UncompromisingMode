local NEUROTIC_MODS = TUNING.DSTU.GREENGEM1_MELEE_SPEED
local NEUROTIC_MOD_CODES = table.invert(NEUROTIC_MODS)

local GemEnchantable = Class(function(self, inst)
    self.inst = inst

    self._enchant_data = net_string(inst.GUID, "gemology.enchant_data", "gemology.enchant_datadirty")
    self.enchant_data = {}
    --[enchantment name] = {t(ier), d(urability)}

    self.inst:ListenForEvent("gemology.enchant_datadirty", function(inst)
        self.enchant_data = json.decode(self._enchant_data:value())
        self.using_chilling_show_spoilage = false
        if self:HasEnchantment("um_gemologybluegem2") and not self.inst:HasTag("show_spoilage") then
            self.inst:AddTag("show_spoilage")
            self.using_chilling_show_spoilage = true
        elseif self.using_chilling_show_spoilage then
            self.inst:RemoveTag("show_spoilage")
            self.using_chilling_show_spoilage = false
        end
    end)

    self._slots = net_int(inst.GUID, "gemology.slots", "gemology.onslotsdirty")
    self.neurotic_enabled = net_bool(inst.GUID, "gemology.neurotic_enabled")
    self.neurotic_mod = net_tinybyte(inst.GUID, "gemology.neurotic_mod")
end)

function GemEnchantable:SetNeuroticMod(mod)
    self.neurotic_enabled:set(mod ~= 0 or false)
    self.neurotic_mod:set(self.neurotic_enabled:value() and NEUROTIC_MOD_CODES[mod] - 1 or 0)
end

function GemEnchantable:GetNeuroticMod()
    return self.neurotic_enabled:value() and NEUROTIC_MODS[self.neurotic_mod:value() + 1] or nil
end

function GemEnchantable:GetEnchantments()
    return self.enchant_data
end

function GemEnchantable:GetEnchantmentTier(enchantment)
    return self.enchant_data[enchantment].t
end

function GemEnchantable:GetEnchantmentDurability(enchantment)
    return self.enchant_data[enchantment].d
end

function GemEnchantable:HasEnchantment(enchantment)
    return self.enchant_data[enchantment] ~= nil
end

function GemEnchantable:GetEnchantmentNames()
    local names = {}
    for name, data in pairs(self.enchant_data) do
        table.insert(names, name)
    end
    return names
end

function GemEnchantable:GetSlots()
    return self._slots:value()
end

function GemEnchantable:GetLowestGemDurability()
    local lowest = nil
    local enchant = nil
    local tier = nil

    for name, data in pairs(self.enchant_data) do
        if lowest == nil or data.d ~= nil and data.d < lowest then
            lowest = data.d
            enchant = name
            tier = data.t
        end
    end

    return enchant, lowest, tier
end

function GemEnchantable:IsEnchanted()
    return next(self:GetEnchantments()) ~= nil
end

return GemEnchantable

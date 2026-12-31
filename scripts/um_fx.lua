local fx = {
    {
        name = "um_ocean_splash",
        bank = "Bubble_fx",
        build = "crab_king_bubble_fx",
        anim = "waterspout",
        sound = "turnoftides/common/together/water/splash/medium",
        fn = function(inst)
            inst.AnimState:SetFinalOffset(1)
        end,
    },
    {
        name = "um_brokentool",
        bank = "broketool",
        build = "broken_tool",
        anim = "used",
        sound = "dontstarve/wilson/use_break",
        nofaced = true,
    },
    {
        name = "wathom_wound_vfx",
        bank = "wathom_wound_vfx",
        build = "wathom_wound_vfx",
        anim = "idle1",
        nofaced = true,
        fn = function(inst)
            inst.AnimState:SetDeltaTimeMultiplier(.85)
        end,
    },
    {
        name = "um_rusk_bundle_unwrap",
        bank = "macruskbundle",
        build = "macruskbundle",
        anim = "unwrap",
        nofaced = true,
    },
}

return fx
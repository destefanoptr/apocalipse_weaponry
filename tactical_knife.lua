core.register_node("apocalipse_weaponry:tactical_knife", {
    description = ("Tactical Knife") .. core.colorize("#06f831", "\nDurability: Infinite\nDamage: 3.5"),
                   _doc_items_longdesc = sword_longdesc,
                   drawtype = "mesh",
                   mesh = "tactical_knife.obj",
                   tiles = {"tactical_knife.png"},
                   wield_scale = {x = 1, y = 1, z = 1},
                   use_texture_alpha = "clip",
                   inventory_image = "tactical_knifeinv.png",
                   _mcl_toollike_wield = true,

                   tool_capabilities = {
                       full_punch_interval = 0.55,
                       max_drop_level = 1,
                       groupcaps = {
                           snappy = {times = {[1] = 1.50, [2] = 0.60, [3] = 0.30}, uses = 100, maxlevel = 3},
                           cracky = {times = {[1] = 1.90, [2] = 0.90, [3] = 0.40}, uses = 100, maxlevel = 3},
                       },
                       damage_groups = {fleshy = 3.5},
                   },

                   groups = {sword = 1, pickaxe = 1, dig_immediate = 3},
                   _mcl_hardness = 1,
                   _mcl_blast_resistance = 5,
                   paramtype = "light",
                   paramtype2 = "facedir",

                   selection_box = {
                       type = "fixed",
                       fixed = {
                           {-0.32, -0.5, -0.3, 0.95, 1.05, 0.3},
                       },
                   },

                   stack_max = 1,

                   on_place = function(itemstack, placer, pointed_thing)
                   return itemstack
                   end,
})

minetest.register_craft({
    output = "apocalipse_weaponry:tactical_knife",
    recipe = {
        {"", "", ""},
        {"", "mcl_core:iron_ingot", "mcl_core:iron_nugget"},
        {"mcl_core:stick", "mcl_core:iron_nugget", ""}
    }
})

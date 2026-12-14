# The whole garden in loaded chunks wilts, gunpowder grains stay as normal gunpowder and pending explosion clouds
# vanish. Used by deactivate, leftovers and activate (leftovers from before). It uses no scoreboard: it works with
# the modifier off too
execute as @e[type=minecraft:creeper,tag=daisukes.plant] at @s run function daisukes:modifiers/power_plants/wilt
execute as @e[type=minecraft:item,tag=daisukes.plant_seed] run function daisukes:modifiers/power_plants/seed/release
execute as @e[type=minecraft:area_effect_cloud] if data entity @s potion_contents.custom_effects[{id: "minecraft:luck"}] run kill @s
tag @e[tag=daisukes.plant_skip] remove daisukes.plant_skip
tag @e[tag=daisukes.plant_cloud] remove daisukes.plant_cloud

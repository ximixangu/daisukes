# Tot el jardi que sigui en chunks carregats es marceix, els grans de polvora queden com a polvora normal i els nuvols
# d'esclat pendents desapareixen. Ho fan servir deactivate, leftovers i activate (restes d'abans). No fa servir cap
# scoreboard: tambe va amb el modificador apagat
execute as @e[type=minecraft:creeper,tag=daisukes.plant] at @s run function daisukes:modifiers/power_plants/wilt
execute as @e[type=minecraft:item,tag=daisukes.plant_seed] run function daisukes:modifiers/power_plants/seed/release
execute as @e[type=minecraft:area_effect_cloud] if data entity @s potion_contents.custom_effects[{id: "minecraft:luck"}] run kill @s
tag @e[tag=daisukes.plant_skip] remove daisukes.plant_skip
tag @e[tag=daisukes.plant_cloud] remove daisukes.plant_cloud

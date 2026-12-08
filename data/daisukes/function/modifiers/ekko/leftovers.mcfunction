# Every second while Ekko is not active: echoes from chunks that weren't loaded, the cut max health of whoever just
# returned (or left at that moment) and the fall protection of whoever hadn't landed yet
execute if data storage daisukes:state {active: ["ekko"]} run return 0
execute as @e[type=minecraft:mannequin,tag=daisukes.ek] at @s run function daisukes:modifiers/ekko/echo/vanish
execute as @a[tag=daisukes.ek_cap] run function daisukes:modifiers/ekko/health/release
execute as @a[tag=daisukes.ek_fall] if predicate daisukes:ekko/on_ground run function daisukes:modifiers/ekko/grace/end
tag @a[tag=daisukes.ek_held] remove daisukes.ek_held

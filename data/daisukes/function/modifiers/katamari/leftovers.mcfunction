# Every second (core/leftovers) while Katamari is not active: players who were offline when it ended go back to normal
# size, and whoever was left in the air loses the safe fall distance when they land
execute if data storage daisukes:state {active: ["katamari"]} run return 0
execute as @a[tag=daisukes.km] run function daisukes:modifiers/katamari/attr/clear
execute as @a[tag=daisukes.km_land] if predicate daisukes:katamari/on_ground run function daisukes:modifiers/katamari/landed

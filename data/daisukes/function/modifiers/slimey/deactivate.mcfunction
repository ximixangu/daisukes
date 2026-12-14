# Back to normal. Whoever is still in the air keeps the fall forgiveness until they land (leftovers). Mobs stop
# oozing (those in unloaded chunks, when they come back: leftovers)
execute as @a run function daisukes:modifiers/slimey/clean
effect clear @e[tag=daisukes.slimey_ooze] minecraft:oozing
tag @e[tag=daisukes.slimey_ooze] remove daisukes.slimey_ooze
scoreboard objectives remove daisukes.slimey
scoreboard objectives remove daisukes.slimey_cm
scoreboard objectives remove daisukes.slimey_v
scoreboard objectives remove daisukes.slimey_t
data remove storage daisukes:slimey t
data remove storage daisukes:slimey f

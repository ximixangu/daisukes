# Too close to a player: not here
execute if entity @a[gamemode=!spectator,distance=..12] run return 0

# Bow with Punch 16 (not dropped on death). Larger follow_range so they notice the player from where they spawn
summon minecraft:skeleton ~ ~ ~ {Tags:["daisukes.voyage_skeleton"],attributes:[{id:"minecraft:follow_range",base:100}],equipment:{mainhand:{id:"minecraft:bow",count:1,components:{"minecraft:enchantments":{"minecraft:punch":16}}}},drop_chances:{mainhand:0.0f}}

scoreboard players set #spawned daisukes.bone_voyage 1

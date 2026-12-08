# Game time in ticks (only advances while the engine runs)
scoreboard players add #elapsed daisukes.engine 1

# First player in the Nether / the End
execute if score #nether_reached daisukes.engine matches 0 as @a at @s if dimension minecraft:the_nether run function daisukes:engine/progress/reach_nether
execute if score #end_reached daisukes.engine matches 0 as @a at @s if dimension minecraft:the_end run function daisukes:engine/progress/reach_end

# Game goals, with hidden advancements of our own using the same criteria as Minecraft's:
#   blaze rod (Into Fire), piglin trade (as in Oh Shiny) and stronghold (Eye Spy)
execute unless score #blaze_reached daisukes.engine matches 1 as @a[advancements={daisukes:progress/blaze_rod=true}] run function daisukes:engine/progress/reach_blaze
execute unless score #piglin_reached daisukes.engine matches 1 as @a[advancements={daisukes:progress/piglin_trade=true}] run function daisukes:engine/progress/reach_piglin
execute unless score #stronghold_reached daisukes.engine matches 1 as @a[advancements={daisukes:progress/stronghold=true}] run function daisukes:engine/progress/reach_stronghold

# Blaze rod and piglin trade, in any order: phase 3 (phase 4 time counts from here)
execute unless score #nether_goals daisukes.engine matches 1 if score #blaze_reached daisukes.engine matches 1 if score #piglin_reached daisukes.engine matches 1 run function daisukes:engine/progress/reach_nether_goals

# Change interval and number of modifiers: recalculated every tick from the settings
function daisukes:engine/progress/update_interval
function daisukes:engine/progress/update_count

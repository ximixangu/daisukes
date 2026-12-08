scoreboard players add #clock daisukes.rush 1
# Intro (1.5 s), 8-note jingle and warm-up with the Konami code (3.5 s)
execute if score #clock daisukes.rush matches 30 as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/arrow_rush/intro
execute if score #clock daisukes.rush matches 30..54 run function daisukes:modifiers/arrow_rush/jingle
execute if score #clock daisukes.rush matches 70 run function daisukes:modifiers/arrow_rush/go

# New round once everyone has been done for a while (rest), with two cues
execute unless entity @a[scores={daisukes.rush=1..}] run scoreboard players remove #next daisukes.rush 1
execute if score #next daisukes.rush matches 20 as @e[type=minecraft:player,gamemode=!spectator] at @s run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.6 1
execute if score #next daisukes.rush matches 10 as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/arrow_rush/ready
execute if score #next daisukes.rush matches ..0 run function daisukes:modifiers/arrow_rush/go

# Clicks on the CLICK boxes: they count for whoever clicked
execute as @e[type=minecraft:interaction,tag=daisukes.rush_box] if data entity @s attack run function daisukes:modifiers/arrow_rush/click
execute as @e[type=minecraft:interaction,tag=daisukes.rush_box] if data entity @s interaction run function daisukes:modifiers/arrow_rush/click

# Whoever died, left and came back or turned spectator loses their sequence (with no damage)
execute as @a[scores={daisukes.rush_d=1..}] run function daisukes:modifiers/arrow_rush/cancel
execute as @a[scores={daisukes.rush_l=1..}] run function daisukes:modifiers/arrow_rush/cancel
execute as @a[gamemode=spectator,scores={daisukes.rush=1..}] run function daisukes:modifiers/arrow_rush/cancel
execute as @a[gamemode=spectator,scores={daisukes.rush=..-1}] run function daisukes:modifiers/arrow_rush/cancel

execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/arrow_rush/player

# Click boxes nobody followed this tick (the step is done or the owner is gone)
kill @e[type=minecraft:interaction,tag=daisukes.rush_box,tag=!daisukes.rush_seen]
tag @e[type=minecraft:interaction,tag=daisukes.rush_seen] remove daisukes.rush_seen

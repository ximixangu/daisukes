# New round for everyone at once. The one at tick 70 is the warm-up (Konami code, no damage)
execute store success score #warm daisukes.rush if score #clock daisukes.rush matches 70
# The next one comes once everyone is done and the rest is over: 6 s going down to 4 s, plus up to 1 s at random
execute store result score #next daisukes.rush run random value 0..20
scoreboard players operation #next daisukes.rush += #rest daisukes.rush
execute if score #rest daisukes.rush matches 82.. run scoreboard players remove #rest daisukes.rush 2
# Level (hidden): 1 at first and +1 every 30 s (600 ticks) it's been active, up to 4 (at 1:30)
scoreboard players operation #lv daisukes.rush = #clock daisukes.rush
scoreboard players operation #lv daisukes.rush /= #300 daisukes.rush
scoreboard players add #lv daisukes.rush 1
execute if score #lv daisukes.rush matches 5.. run scoreboard players set #lv daisukes.rush 4
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/arrow_rush/start

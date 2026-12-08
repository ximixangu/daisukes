execute if score #deaf daisukes.hush matches 1.. run scoreboard players remove #deaf daisukes.hush 1
execute if score #sink daisukes.hush matches 1 run kill @e[type=block_display,tag=daisukes.hush_mouth]
execute if score #sink daisukes.hush matches 1.. run scoreboard players remove #sink daisukes.hush 1

# The silence empties the bar: 1 per living player and tick
execute store result score #players daisukes.hush if entity @e[type=player,gamemode=!spectator]
scoreboard players operation #noise daisukes.hush -= #players daisukes.hush
execute if score #noise daisukes.hush matches ..-1 run scoreboard players set #noise daisukes.hush 0
execute store result bossbar daisukes:hush value run scoreboard players get #noise daisukes.hush

# Colors, heartbeat and scream by the per-mille of the bar (#max, activate). If the datapack was updated with Hush
# active, activate didn't set it: 1000, as before
execute unless score #max daisukes.hush matches 1.. run scoreboard players set #1000 daisukes.hush 1000
execute unless score #max daisukes.hush matches 1.. run scoreboard players set #max daisukes.hush 1000
scoreboard players operation #pct daisukes.hush = #noise daisukes.hush
scoreboard players operation #pct daisukes.hush *= #1000 daisukes.hush
scoreboard players operation #pct daisukes.hush /= #max daisukes.hush
execute if score #pct daisukes.hush matches ..499 run bossbar set daisukes:hush color green
execute if score #pct daisukes.hush matches 500..799 run bossbar set daisukes:hush color yellow
execute if score #pct daisukes.hush matches 800.. run bossbar set daisukes:hush color red
execute if score #ring daisukes.hush matches 0 run bossbar set daisukes:hush players @a
execute if score #ring daisukes.hush matches 0 if score #pct daisukes.hush matches 800.. as @a at @s run playsound minecraft:entity.warden.heartbeat master @s ~ ~ ~ 0.8 1

execute if score #pct daisukes.hush matches 1000.. run function daisukes:modifiers/hush/start

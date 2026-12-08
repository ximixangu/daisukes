# 20-tick clock: tracks sound every 5 (#c5), lit mines blink every 2 (#c4) and the turning brake is checked every
# second (free)
scoreboard players add #clock daisukes.tk 1
execute if score #clock daisukes.tk matches 20.. run scoreboard players set #clock daisukes.tk 0
scoreboard players operation #c5 daisukes.tk = #clock daisukes.tk
scoreboard players operation #c5 daisukes.tk %= #5 daisukes.tk
scoreboard players operation #c4 daisukes.tk = #clock daisukes.tk
scoreboard players operation #c4 daisukes.tk %= #4 daisukes.tk

# Players without an id (just joined): each mine knows whose it is
execute as @a unless score @s daisukes.tk_id matches 1.. run function daisukes:modifiers/tank/new_id

# Each player: jump, Shift and turning. If someone turns spectator while turning, the brake goes (or they'd keep a
# narrow FOV)
execute as @a[gamemode=!spectator] at @s run function daisukes:modifiers/tank/player
execute as @a[gamemode=spectator,tag=daisukes.tk_turn] run function daisukes:modifiers/tank/release

# Lit mines, only if any (#lit): countdown and blast
execute if score #lit daisukes.tk matches 1.. run function daisukes:modifiers/tank/lit

# 4 times per second, every mine: those left without ground break (mine/check)
execute if score #c5 daisukes.tk matches 1 as @e[type=minecraft:block_display,tag=daisukes.tk_mine] at @s run function daisukes:modifiers/tank/mine/check

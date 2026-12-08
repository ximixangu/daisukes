# Laser Eyes: every player shoots two lasers from their eyes, always, as far as they look (up to #range blocks).
# Whatever they stare at for #ignite ticks catches fire: a block, a mob or another player. Others see their lasers (and
# they do in F5), but not in first person (beam/update)
#  daisukes.le: global values (#...)
#  daisukes.le_id: number of each player and of each mob someone looked at; on lasers and the mark, their owner's
#  daisukes.le_tgt: what each player heats: mob or player number, 0 a block (its mark is there) or -1 nothing
#  daisukes.le_heat: ticks the player has been looking at the same thing
#  daisukes.le_len: length of their lasers the last time they were stretched (eighths of a block)
scoreboard objectives add daisukes.le dummy
scoreboard objectives add daisukes.le_id dummy
scoreboard objectives add daisukes.le_tgt dummy
scoreboard objectives add daisukes.le_heat dummy
scoreboard objectives add daisukes.le_len dummy
scoreboard players set #2 daisukes.le 2
scoreboard players set #3 daisukes.le 3
scoreboard players set #4 daisukes.le 4
scoreboard players set #8 daisukes.le 8

# =====================================================================
#  SETTINGS
# =====================================================================
# Laser reach, in blocks (8-256)
scoreboard players set #range daisukes.le 128
# Ticks looking at the same thing until it catches fire (20 = 1 s; 8-200)
scoreboard players set #ignite daisukes.le 8
# =====================================================================

execute if score #range daisukes.le matches ..7 run scoreboard players set #range daisukes.le 8
execute if score #range daisukes.le matches 257.. run scoreboard players set #range daisukes.le 256
execute if score #ignite daisukes.le matches ..7 run scoreboard players set #ignite daisukes.le 8
execute if score #ignite daisukes.le matches 201.. run scoreboard players set #ignite daisukes.le 200
scoreboard players operation #reach daisukes.le = #range daisukes.le
scoreboard players operation #reach daisukes.le *= #8 daisukes.le
# At 3/4 of the heating, the warning crackle
scoreboard players operation #warn daisukes.le = #ignite daisukes.le
scoreboard players operation #warn daisukes.le *= #3 daisukes.le
scoreboard players operation #warn daisukes.le /= #4 daisukes.le
scoreboard players set #time daisukes.le 0

# Leftovers from an earlier activation (if it wasn't deactivated)
kill @e[tag=daisukes.le,type=!minecraft:player]
tag @a remove daisukes.le_me
tag @a remove daisukes.le_ghost

# Intro: the eyes charge for 1.5 s (guardian beam sound) and then light up (tick)
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run playsound minecraft:entity.guardian.attack master @a ~ ~ ~ 1 1.3

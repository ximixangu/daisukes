# Spooky. Every (non-spectator) player wears a carved pumpkin with Curse of Binding: in survival and adventure it can't
# be taken off, and it blocks the view like any pumpkin. Whatever was on the head (helmet, mob head, nothing...) isn't
# lost: it's kept inside the pumpkin itself (custom_data daisukes_pumpkin.helmet) and returns at the end. On death, the
# dropped pumpkin turns into what it kept (it drops where you died, as the helmet would) and you get a new one on
# respawn (tick).
# Also, every mob is invisible (tag daisukes.sp_hid) until one gets too close to someone: then it appears suddenly with
# a scream (scare) and stays visible (tag daisukes.sp_seen)
scoreboard objectives add daisukes.sp dummy
scoreboard objectives add daisukes.sp_cd dummy

# ================================ SETTINGS ================================
# Distance, in tenths of a block, at which an invisible mob scares you and appears: 30 = 3 blocks, 25 = 2.5
scoreboard players set #distance daisukes.sp 30
# Minimum time between two scares of the same player, in ticks (40 = 2 s). Meanwhile, mobs that get close stay
# invisible and appear when the wait is over. 0: no wait
scoreboard players set #cooldown daisukes.sp 40
# ==========================================================================

execute if score #distance daisukes.sp matches ..0 run scoreboard players set #distance daisukes.sp 1
execute if score #distance daisukes.sp matches 321.. run scoreboard players set #distance daisukes.sp 320
execute if score #cooldown daisukes.sp matches ..-1 run scoreboard players set #cooldown daisukes.sp 0
execute if score #cooldown daisukes.sp matches 1201.. run scoreboard players set #cooldown daisukes.sp 1200
execute store result storage daisukes:spooky near.d double 0.1 run scoreboard players get #distance daisukes.sp

kill @e[type=minecraft:item_display,tag=daisukes.sp_tmp]
execute as @e[type=minecraft:player,gamemode=!spectator] unless items entity @s armor.head minecraft:carved_pumpkin[minecraft:custom_data~{daisukes_pumpkin: {}}] at @s run function daisukes:modifiers/spooky/wear
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/spooky/intro

# Mobs vanish in a puff of smoke. The first scare can't come before the wait: so it doesn't overlap with the pumpkin
execute as @e[type=!minecraft:player,type=!#daisukes:non_mob,tag=!daisukes.sp_hid,tag=!daisukes.sp_seen] run function daisukes:modifiers/spooky/hide
execute at @e[tag=daisukes.sp_hid] run particle minecraft:large_smoke ~ ~0.6 ~ 0.25 0.4 0.25 0.01 8
scoreboard players operation @a daisukes.sp_cd = #cooldown daisukes.sp

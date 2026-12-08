# 1 s clock: every second the tails of those who are gone are checked (sweep)
scoreboard players add #clock daisukes.sn 1
execute if score #clock daisukes.sn matches 20.. run scoreboard players set #clock daisukes.sn 0

# Animations: segments placed the previous tick grow to a full block, leaving ones shrink and disappear, and those that
# just bit someone turn green again
execute as @e[type=minecraft:block_display,tag=daisukes.sn_new] run function daisukes:modifiers/snake/seg/grow
execute as @e[type=minecraft:block_display,tag=daisukes.sn_dying] run function daisukes:modifiers/snake/seg/fade
execute as @e[type=minecraft:block_display,tag=daisukes.sn_flash] run function daisukes:modifiers/snake/seg/flash

# Players without an id (just joined): each segment knows whose it is
execute as @a unless score @s daisukes.sn_id matches 1.. run function daisukes:modifiers/snake/new_id

# Cake: each slice eaten also grows the tail (other food goes through the snake/eat advancement)
execute as @a[scores={daisukes.sn_cake=1..}] run function daisukes:modifiers/snake/cake

# Dead and spectators: their tail disappears and, when they play again, they start anew wherever they are
execute as @a[scores={daisukes.sn_dead=1..}] run function daisukes:modifiers/snake/forget
execute as @a[gamemode=spectator,tag=daisukes.sn_on] run function daisukes:modifiers/snake/forget

# Each living non-spectator player: where they are (and the tail, if they changed column) and whether they touch a tail
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/snake/player

# New segments: they start hurting once their owner stops touching them
execute as @e[type=minecraft:block_display,tag=daisukes.sn_fresh] at @s run function daisukes:modifiers/snake/seg/arm

# Every second: tails of those who are gone (disconnected) and from an earlier activation are removed
execute if score #clock daisukes.sn matches 0 run function daisukes:modifiers/snake/sweep

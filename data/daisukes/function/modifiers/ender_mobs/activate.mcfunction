# Ender Mobs. Player hit: the ender_mobs/player_hit advancement marks the mob instantly (on_player_hit) and it jumps
# next tick. Any other damage (other mobs, fire, falls...) and random jumps: each mob near a player is checked one
# tick in 8 (check). No new entities: only tags and scores on the mobs themselves
scoreboard objectives add daisukes.em dummy
scoreboard objectives add daisukes.em_ht dummy
scoreboard objectives add daisukes.em_last dummy

# =====================================================================
#  SETTINGS (read on activation: after changing them, /reload and activate it again)
# =====================================================================
# Jump distance, in blocks and any direction: from #near to #far (1-16)
scoreboard players set #near daisukes.em 3
scoreboard players set #far daisukes.em 12
# Random jumps: how often each mob jumps on average, in seconds (0 = never)
scoreboard players set #random_time daisukes.em 15
# Who jumps at random: 0 only hostile mobs (doesn't empty pens or villager halls); 1 all
scoreboard players set #random_all daisukes.em 1
# Damage not from a player (other mobs, fire, falls...) also makes them jump: 1 yes; 0 no (cheaper)
scoreboard players set #any_damage daisukes.em 1
# Minimum ticks between two jumps of the same mob, except for player hits (40 = 2 s: a burning mob doesn't jump on
# every burn)
scoreboard players set #cooldown daisukes.em 20
# Radius around players where mobs are watched (any damage and random jumps; 8-128)
scoreboard players set #radius daisukes.em 48
# =====================================================================

execute if score #near daisukes.em matches ..0 run scoreboard players set #near daisukes.em 1
execute if score #near daisukes.em matches 17.. run scoreboard players set #near daisukes.em 16
execute if score #far daisukes.em matches 17.. run scoreboard players set #far daisukes.em 16
execute if score #far daisukes.em < #near daisukes.em run scoreboard players operation #far daisukes.em = #near daisukes.em
execute if score #random_time daisukes.em matches ..-1 run scoreboard players set #random_time daisukes.em 0
execute if score #cooldown daisukes.em matches ..-1 run scoreboard players set #cooldown daisukes.em 0
execute if score #radius daisukes.em matches ..7 run scoreboard players set #radius daisukes.em 8
execute if score #radius daisukes.em matches 129.. run scoreboard players set #radius daisukes.em 128

# Possible jump distances (#span) and chance of a random jump at each check, in ten-thousandths (#chance): each mob
# is checked 2.5 times per second, so 4000 / #random_time
scoreboard players operation #span daisukes.em = #far daisukes.em
scoreboard players operation #span daisukes.em -= #near daisukes.em
scoreboard players add #span daisukes.em 1
scoreboard players set #chance daisukes.em 0
execute if score #random_time daisukes.em matches 1.. run scoreboard players set #chance daisukes.em 4000
execute if score #random_time daisukes.em matches 1.. run scoreboard players operation #chance daisukes.em /= #random_time daisukes.em

# Mobs must be watched (#watch) if there's damage of any kind or random jumps; all of them (#watch_all) or only hostile
scoreboard players set #watch daisukes.em 0
execute if score #any_damage daisukes.em matches 1 run scoreboard players set #watch daisukes.em 1
execute if score #chance daisukes.em matches 1.. run scoreboard players set #watch daisukes.em 1
scoreboard players set #watch_all daisukes.em 0
execute if score #any_damage daisukes.em matches 1 run scoreboard players set #watch_all daisukes.em 1
execute if score #chance daisukes.em matches 1.. if score #random_all daisukes.em matches 1 run scoreboard players set #watch_all daisukes.em 1
execute store result storage daisukes:ender_mobs config.radius int 1 run scoreboard players get #radius daisukes.em
scoreboard players operation #keep daisukes.em = #radius daisukes.em
scoreboard players add #keep daisukes.em 16
execute store result storage daisukes:ender_mobs config.keep int 1 run scoreboard players get #keep daisukes.em

scoreboard players set #8 daisukes.em 8
scoreboard players set #40 daisukes.em 40
scoreboard players set #hits daisukes.em 0
scoreboard players set #rr daisukes.em 0
function daisukes:modifiers/ender_mobs/clear
advancement revoke @a only daisukes:ender_mobs/player_hit
execute as @a at @s run function daisukes:modifiers/ender_mobs/intro

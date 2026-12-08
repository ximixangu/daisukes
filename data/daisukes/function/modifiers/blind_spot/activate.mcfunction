# Blind Spot: invisible TNT charges everywhere around players (new ones appear as you move). Sneaking reveals them
# within 5.5 blocks; walking, within 1.5. They stay marked for 10 s. Stepping on one lights it.
#  daisukes.bspot: age of each charge, place in the chain (lit) and global values (#...)
#  daisukes.bspot_fx: unlit charge = time it stays marked; lit = fuse
scoreboard objectives add daisukes.bspot dummy
scoreboard objectives add daisukes.bspot_fx dummy
scoreboard players set #20 daisukes.bspot 20

# Values: at most #cap charges within 16 blocks of each player. Every second the field around each player is topped
# up again, 6-16 blocks away, all around
scoreboard players set #cap daisukes.bspot 30
scoreboard players set #fill daisukes.bspot 0

# Intro: a horn and the field already full around everyone
execute as @e[type=minecraft:player] at @s run playsound minecraft:item.goat_horn.sound.2 master @s ~ ~ ~ 1 0.9
scoreboard players set #try daisukes.bspot 24
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/blind_spot/fill_loop

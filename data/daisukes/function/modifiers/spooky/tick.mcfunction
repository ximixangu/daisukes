# Whoever isn't wearing the pumpkin (just joined or respawned, stopped being spectator...) gets one, with whatever is on
# their head inside. Living players only (@e): those on the death screen get it on respawn
execute as @e[type=minecraft:player,gamemode=!spectator] unless items entity @s armor.head minecraft:carved_pumpkin[minecraft:custom_data~{daisukes_pumpkin: {}}] at @s run function daisukes:modifiers/spooky/wear

# Pumpkins off the head: in the inventory or the offhand (in creative it can be taken off) and on the ground (dropped on
# death, also when respawning instantly far away). They turn back into what they kept before anyone can pick them up
execute as @a if items entity @s container.* minecraft:carved_pumpkin[minecraft:custom_data~{daisukes_pumpkin: {}}] at @s run function daisukes:modifiers/spooky/strays
execute as @a if items entity @s weapon.offhand minecraft:carved_pumpkin[minecraft:custom_data~{daisukes_pumpkin: {}}] at @s run function daisukes:modifiers/spooky/strays
execute as @e[type=minecraft:item] if items entity @s contents minecraft:carved_pumpkin[minecraft:custom_data~{daisukes_pumpkin: {}}] run function daisukes:modifiers/spooky/unwrap/ground

# New mobs (just spawned or loaded): invisible. Every second, those that lost their invisibility get it back (second)
execute as @e[type=!minecraft:player,type=!#daisukes:non_mob,tag=!daisukes.sp_hid,tag=!daisukes.sp_seen] run function daisukes:modifiers/spooky/hide
scoreboard players add #t daisukes.sp 1
execute if score #t daisukes.sp matches 20.. run function daisukes:modifiers/spooky/second

# Scares: whoever has a hidden mob close enough (near). Each player's scare cooldown goes down every tick
scoreboard players remove @a[scores={daisukes.sp_cd=1..}] daisukes.sp_cd 1
function daisukes:modifiers/spooky/near with storage daisukes:spooky near

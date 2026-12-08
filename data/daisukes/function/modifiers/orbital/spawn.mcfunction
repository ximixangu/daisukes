# At most 3 live orbs per player: with 3 already, try again in 1 s
scoreboard players set #n daisukes.orb 0
execute as @e[type=minecraft:interaction,tag=daisukes.orb] if score @s daisukes.orb_owner = #owner daisukes.orb run scoreboard players add #n daisukes.orb 1
execute if score #n daisukes.orb matches 3.. run return run scoreboard players set @s daisukes.orb_timer 20

# The next one: sooner each time (from 10 s to 5.5 s in 90 s), with up to 2 s of randomness
scoreboard players operation #t daisukes.orb = #time daisukes.orb
scoreboard players operation #t daisukes.orb /= #20 daisukes.orb
scoreboard players set #wait daisukes.orb 100
scoreboard players operation #wait daisukes.orb -= #t daisukes.orb
execute if score #wait daisukes.orb matches ..109 run scoreboard players set #wait daisukes.orb 110
execute store result score #t daisukes.orb run random value 0..40
scoreboard players operation #wait daisukes.orb += #t daisukes.orb
scoreboard players operation @s daisukes.orb_timer = #wait daisukes.orb

function daisukes:modifiers/orbital/pick
# From 60 s on, one time in four two come out
execute store result score #t daisukes.orb run random value 1..4
execute if score #time daisukes.orb matches 1200.. if score #n daisukes.orb matches ..1 if score #t daisukes.orb matches 1 run function daisukes:modifiers/orbital/pick

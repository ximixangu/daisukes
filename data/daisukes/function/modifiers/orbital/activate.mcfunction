# Orbital: orbs circle you and must be hit before they explode
#  orb: global values | orb_id: player / orb (and its skins) | orb_owner: whose orb it is
#  orb_age, orb_life: age and fuse (ticks) | orb_color: outline | orb_hp: hits it takes | orb_size: skin size
#  orb_timer: ticks to this player's next orb
scoreboard objectives add daisukes.orb dummy
scoreboard objectives add daisukes.orb_id dummy
scoreboard objectives add daisukes.orb_owner dummy
scoreboard objectives add daisukes.orb_age dummy
scoreboard objectives add daisukes.orb_life dummy
scoreboard objectives add daisukes.orb_color dummy
scoreboard objectives add daisukes.orb_hp dummy
scoreboard objectives add daisukes.orb_size dummy
scoreboard objectives add daisukes.orb_timer dummy
scoreboard players set #6 daisukes.orb 6
scoreboard players set #20 daisukes.orb 20
scoreboard players set #1000 daisukes.orb 1000

# Time since it started (raises the difficulty) and how many orb kinds can come up already
scoreboard players set #time daisukes.orb 0
scoreboard players set #kinds daisukes.orb 6

# Intro: the five orbs come out of every player in a star and break at once
execute as @e[type=minecraft:player,gamemode=!spectator] at @s anchored eyes positioned ^ ^ ^ run function daisukes:modifiers/orbital/intro

# Each player with their shadow
execute as @e[type=player,gamemode=!spectator] at @s run function daisukes:modifiers/shadow/player

# Shadows nobody claimed (the player left, died or is too far) disappear
execute as @e[type=mannequin,tag=daisukes.shadow,tag=!daisukes.shadow_claimed] at @s run function daisukes:modifiers/shadow/vanish
tag @e[type=mannequin,tag=daisukes.shadow_claimed] remove daisukes.shadow_claimed

# Metronome: a beat every 10 ticks (120 BPM)
scoreboard players add #tick daisukes.shadow 1
execute if score #tick daisukes.shadow matches 10.. run function daisukes:modifiers/shadow/beat

# Look: dark aura, they rise after each beat and a ring of fire where they'll strike
execute as @e[type=mannequin,tag=daisukes.shadow] at @s run particle minecraft:squid_ink ~ ~1 ~ 0.2 0.5 0.2 0 1
execute if score #tick daisukes.shadow matches 4 as @e[type=mannequin,tag=daisukes.shadow] run data merge entity @s {pose: "standing"}
execute as @e[type=mannequin,tag=daisukes.shadow_armed] at @s run function daisukes:modifiers/shadow/ring

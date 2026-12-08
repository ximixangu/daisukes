# Macro {pitch: high note of the chord, bass: bass note}. All shadows play the chord and the ones that jumped strike
$execute as @e[type=mannequin,tag=daisukes.shadow] at @s run playsound minecraft:block.note_block.bell hostile @a ~ ~ ~ 1.5 $(pitch)
$execute as @e[type=mannequin,tag=daisukes.shadow] at @s run playsound minecraft:block.note_block.bass hostile @a ~ ~ ~ 1.5 $(bass)
execute as @e[type=mannequin,tag=daisukes.shadow_armed] at @s run function daisukes:modifiers/shadow/hit

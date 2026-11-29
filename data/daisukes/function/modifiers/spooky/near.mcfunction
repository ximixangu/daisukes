# Macro: {d}, la distancia de l'ensurt (activate). Cada tick: qui es viu, no es espectador, no s'ha espantat fa poc
# (sp_cd) i te un mob amagat prou a prop, s'espanta (scare)
$execute as @e[type=minecraft:player,gamemode=!spectator] unless score @s daisukes.sp_cd matches 1.. at @s if entity @e[tag=daisukes.sp_hid,distance=..$(d)] run function daisukes:modifiers/spooky/scare with storage daisukes:spooky near

# Macro {d}, the scare distance (activate). Every tick: whoever is alive, not a spectator, not scared recently (sp_cd)
# and has a hidden mob close enough gets scared (scare)
$execute as @e[type=minecraft:player,gamemode=!spectator] unless score @s daisukes.sp_cd matches 1.. at @s if entity @e[tag=daisukes.sp_hid,distance=..$(d)] run function daisukes:modifiers/spooky/scare with storage daisukes:spooky near

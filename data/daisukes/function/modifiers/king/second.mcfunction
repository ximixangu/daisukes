# Every second (tick). Kings: keep glowing, and those left without a crown stop being Kings
execute as @e[tag=daisukes.king] run function daisukes:modifiers/king/ruler/check

# Heirs and players with the mark but no crown coming or worn (it faded...): mark removed
execute as @e[tag=daisukes.king_heir] run function daisukes:modifiers/king/ruler/heir_check
execute as @a[tag=daisukes.king_wearer] run function daisukes:modifiers/king/player/wearer_check

# Crowns: fade if nobody is near, look for a new King when the interregnum ends and bob
scoreboard players add #bob daisukes.king 1
execute if score #bob daisukes.king matches 2.. run scoreboard players set #bob daisukes.king 0
execute as @e[type=minecraft:text_display,tag=daisukes.king_crown] at @s run function daisukes:modifiers/king/crown/second
function daisukes:modifiers/king/bar/sweep

# Whoever has no crown within 48 blocks: if monsters are near, one is crowned
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/king/court/found

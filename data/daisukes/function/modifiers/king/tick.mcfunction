scoreboard players add #clock daisukes.king 1
scoreboard players operation #t daisukes.king = #clock daisukes.king
scoreboard players operation #t daisukes.king %= #20 daisukes.king
scoreboard players operation #q daisukes.king = #t daisukes.king
scoreboard players operation #q daisukes.king %= #5 daisukes.king

# Intro: trumpet fanfare for everyone
execute if score #clock daisukes.king matches ..15 run function daisukes:modifiers/king/herald

# Crowns, every tick: is the King alive? Where does it fly? Does it follow its wearer?
execute as @e[type=minecraft:text_display,tag=daisukes.king_crown] at @s run function daisukes:modifiers/king/crown/tick

# Every half second: each King's court is invincible (and every 2 s, golden threads to the King)
execute if score #t daisukes.king matches 0 run function daisukes:modifiers/king/court/pass
execute if score #t daisukes.king matches 10 run function daisukes:modifiers/king/court/pass

# Every second (from 2 s on): new Kings, heirs, abdications and checks
execute if score #t daisukes.king matches 5 if score #clock daisukes.king matches 40.. run function daisukes:modifiers/king/second

# Each court's bar (King's health or interregnum), every 5 ticks
execute if score #q daisukes.king matches 2 as @e[type=minecraft:text_display,tag=daisukes.king_crown] at @s run function daisukes:modifiers/king/bar/tick

# Each player's wait between "Protected by the King" warnings
scoreboard players remove @a[scores={daisukes.king=1..}] daisukes.king 1

# Whoever killed a King (advancement king/regicide) already got the crown this tick (crown/regicide)
tag @a remove daisukes.king_slayer

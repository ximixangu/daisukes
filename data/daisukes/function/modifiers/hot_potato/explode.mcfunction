execute at @e[type=item_display,tag=daisukes.hot_potato] run function daisukes:modifiers/hot_potato/boom
kill @e[type=item_display,tag=daisukes.hot_potato]
tag @a remove daisukes.hot_potato_holder
tag @e[tag=daisukes.hot_potato_holder] remove daisukes.hot_potato_holder
bossbar set daisukes:hot_potato players

# A 5 s truce, then it comes again
scoreboard players set #phase daisukes.hot_potato 0
scoreboard players set #time daisukes.hot_potato 100

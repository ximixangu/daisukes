kill @e[type=item_display,tag=daisukes.hot_potato]
tag @a remove daisukes.hot_potato_holder
tag @e[tag=daisukes.hot_potato_holder] remove daisukes.hot_potato_holder
tag @e[tag=daisukes.hot_potato_next] remove daisukes.hot_potato_next
bossbar remove daisukes:hot_potato
scoreboard objectives remove daisukes.hot_potato
scoreboard objectives remove daisukes.hot_potato_hit

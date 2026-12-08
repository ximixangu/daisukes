# As the player when their echo's time is up: back where they were, with the health they had, and the echo goes
execute store result storage daisukes:ekko key.id int 1 run scoreboard players get @s daisukes.ek_id
data remove storage daisukes:ekko cur
function daisukes:modifiers/ekko/echo/load with storage daisukes:ekko key
# No data (shouldn't happen): only the echo fades
execute unless data storage daisukes:ekko cur.dim run return run function daisukes:modifiers/ekko/cancel
function daisukes:modifiers/ekko/echo/forget with storage daisukes:ekko key

# Blue sparks from here. The rest from where they arrived (~ ~ ~ would still be where they were)
particle minecraft:dust{color:[0.33,0.33,1.0],scale:1.0} ~ ~0.9 ~ 0.3 0.5 0.3 0 16
function daisukes:modifiers/ekko/echo/jump with storage daisukes:ekko cur
execute at @s run function daisukes:modifiers/ekko/back

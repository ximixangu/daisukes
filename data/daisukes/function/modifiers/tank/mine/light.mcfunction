# As a mine lighting up (in order, from the nearest to the player to the furthest): explodes in #f ticks, and the next
# one #chain ticks later
tag @s add daisukes.tk_lit
scoreboard players operation @s daisukes.tk = #f daisukes.tk
scoreboard players operation #f daisukes.tk += #chain daisukes.tk
scoreboard players add #lit daisukes.tk 1
function daisukes:modifiers/tank/mine/red

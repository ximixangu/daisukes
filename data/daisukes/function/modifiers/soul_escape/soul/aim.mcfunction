# Gets ready to dive at the player (soul/strike). Takes the turn: the others wait
tag @s remove daisukes.soul_hunt
tag @s add daisukes.soul_strike
scoreboard players set @s daisukes.soul 0
scoreboard players add #busy daisukes.soul 1

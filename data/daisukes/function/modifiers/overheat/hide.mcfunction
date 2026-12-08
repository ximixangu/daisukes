# As a dead or spectator player with a bar: it hides (player shows it again when they play again)
execute store result storage daisukes:heat tmp.id int 1 run scoreboard players get @s daisukes.heat_id
function daisukes:modifiers/overheat/bar/hide with storage daisukes:heat tmp

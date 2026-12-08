# Click on a box (left or right): counts for whoever clicked
execute on attacker run tag @s add daisukes.rush_clicked
execute on target run tag @s add daisukes.rush_clicked
data remove entity @s attack
data remove entity @s interaction

# As the new rider, where it is: an adult (riders are) and off the chicken if it came with one (chicken jockey), it
# gets on the new mount (zt_new) and joins the horde (horde/join)
ride @s dismount
data merge entity @s {IsBaby: 0b}
ride @s mount @n[tag=daisukes.zt_new]
function daisukes:modifiers/zombie_tsunami/horde/join

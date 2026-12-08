# Com al genet nou, on es: adult (els genets ho son) i fora de la gallina si n'ha sortit amb una (genet de gallina),
# puja a la muntura nova (zt_new) i es de l'horda (horde/join)
ride @s dismount
data merge entity @s {IsBaby: 0b}
ride @s mount @n[tag=daisukes.zt_new]
function daisukes:modifiers/zombie_tsunami/horde/join

# Li cau el que porta a la ma (o a l'altra ma), i no ho pot recollir fins al cap de 2 s. Amb les mans buides, debilitat
execute if items entity @s weapon.mainhand * run return run function daisukes:modifiers/trivia/punish/throw {s: "weapon.mainhand"}
execute if items entity @s weapon.offhand * run return run function daisukes:modifiers/trivia/punish/throw {s: "weapon.offhand"}
effect give @s minecraft:weakness 20 1
playsound minecraft:block.beacon.deactivate player @a ~ ~ ~ 1 1

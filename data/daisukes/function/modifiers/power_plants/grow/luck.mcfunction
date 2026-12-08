# Com a creeper del jardi arrencat: efecte luck, sense particules, de nivell 1, 2 o 3 segons la fase (1000000 s: no
# s'acaba mai, i no depen de com es copien els efectes infinits). No fa res a un mob, pero quan esclata el passa al nuvol
# que deixa, i aixi es sap que ha esclatat i de quina fase era (boom/cloud)
execute if score @s daisukes.plant_g matches ..1 run effect give @s minecraft:luck 1000000 0 true
execute if score @s daisukes.plant_g matches 2 run effect give @s minecraft:luck 1000000 1 true
execute if score @s daisukes.plant_g matches 3.. run effect give @s minecraft:luck 1000000 2 true

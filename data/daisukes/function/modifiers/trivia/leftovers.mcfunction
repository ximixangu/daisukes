# Cada segon mentre Trivia no esta actiu: qui no hi era en desactivar-lo, carbasses del castig que tornen (un altre
# modificador les havia guardades) i teranyines en chunks que no hi eren
execute if data storage daisukes:state {active: ["trivia"]} run return 0
execute as @a[tag=daisukes.trivia] run function daisukes:modifiers/trivia/clean
execute as @a if items entity @s armor.head *[minecraft:custom_data~{daisukes_trivia: {}}] run item replace entity @s armor.head with minecraft:air
execute as @e[type=minecraft:marker,tag=daisukes.trivia_web] at @s run function daisukes:modifiers/trivia/punish/web_off

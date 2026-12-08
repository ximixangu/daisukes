# Com al jugador, on es: de cop mira just al cel o just a terra, a l'atzar; si ja hi mira gairebe (a menys de 30
# graus), a l'altre costat, perque sempre es noti. El ~ es el gir horitzontal que ja tenia: cap on camina no canvia
function daisukes:modifiers/drifting/wait
execute if entity @s[x_rotation=-90..-60] run return run rotate @s ~ 90
execute if entity @s[x_rotation=60..90] run return run rotate @s ~ -90
execute store result score #r daisukes.drifting run random value 0..1
execute if score #r daisukes.drifting matches 0 run return run rotate @s ~ -90
rotate @s ~ 90

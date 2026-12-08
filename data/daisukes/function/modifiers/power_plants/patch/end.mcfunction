# Com a jugador, on s'ha aturat el raig. Massa a prop (paret al davant): aquest no. Si no, busca terra baixant
# (spot/down), com a molt 8 blocs per sota dels ulls
execute if score #steps daisukes.plant < #dmin daisukes.plant run return 0
scoreboard players set #down daisukes.plant 0
scoreboard players set #down_max daisukes.plant 9
scoreboard players set #mode daisukes.plant 1
execute align xyz positioned ~0.5 ~ ~0.5 run function daisukes:modifiers/power_plants/spot/down

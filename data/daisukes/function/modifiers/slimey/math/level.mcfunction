# #n (deumilesimes) -> #q, nivell del gruixut (128 + arrodonir(#n / 1000)), i #r, nivell del fi amb el que hi falta
# (128 + arrodonir(resta / 10)). Tots dos entre 1 i 255
scoreboard players operation #q daisukes.slimey = #n daisukes.slimey
scoreboard players add #q daisukes.slimey 500
scoreboard players operation #q daisukes.slimey /= #1000 daisukes.slimey
execute if score #q daisukes.slimey matches 128.. run scoreboard players set #q daisukes.slimey 127
execute if score #q daisukes.slimey matches ..-128 run scoreboard players set #q daisukes.slimey -127
scoreboard players operation #r daisukes.slimey = #q daisukes.slimey
scoreboard players operation #r daisukes.slimey *= #-1 daisukes.slimey
scoreboard players operation #r daisukes.slimey *= #1000 daisukes.slimey
scoreboard players operation #r daisukes.slimey += #n daisukes.slimey
scoreboard players add #r daisukes.slimey 5
scoreboard players operation #r daisukes.slimey /= #10 daisukes.slimey
execute if score #r daisukes.slimey matches 128.. run scoreboard players set #r daisukes.slimey 127
execute if score #r daisukes.slimey matches ..-128 run scoreboard players set #r daisukes.slimey -127
scoreboard players add #q daisukes.slimey 128
scoreboard players add #r daisukes.slimey 128

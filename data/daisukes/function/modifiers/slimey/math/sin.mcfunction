# #x degrees -> #r = sin x (ten-thousandths)
scoreboard players operation #x daisukes.slimey %= #360 daisukes.slimey
scoreboard players set #neg daisukes.slimey 0
execute if score #x daisukes.slimey matches 180.. run scoreboard players set #neg daisukes.slimey 1
execute if score #x daisukes.slimey matches 180.. run scoreboard players remove #x daisukes.slimey 180
scoreboard players operation #t daisukes.slimey = #180 daisukes.slimey
scoreboard players operation #t daisukes.slimey -= #x daisukes.slimey
scoreboard players operation #t daisukes.slimey *= #x daisukes.slimey
scoreboard players operation #r daisukes.slimey = #t daisukes.slimey
scoreboard players operation #r daisukes.slimey *= #40000 daisukes.slimey
scoreboard players operation #d daisukes.slimey = #40500 daisukes.slimey
scoreboard players operation #d daisukes.slimey -= #t daisukes.slimey
scoreboard players operation #r daisukes.slimey /= #d daisukes.slimey
execute if score #neg daisukes.slimey matches 1 run scoreboard players operation #r daisukes.slimey *= #-1 daisukes.slimey

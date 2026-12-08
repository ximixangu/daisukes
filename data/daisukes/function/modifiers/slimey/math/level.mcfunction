# #n (ten-thousandths) -> #q, coarse level (128 + round(#n / 1000)), and #r, fine level with the rest
# (128 + round(rest / 10)). Both between 1 and 255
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

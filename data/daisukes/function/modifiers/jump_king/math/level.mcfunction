# #n (ten-thousandths) -> #q, coarse level (128 + round(#n / 1000)), and #r, fine level with the rest
# (128 + round(rest / 10)). Both between 1 and 255
scoreboard players operation #q daisukes.jk = #n daisukes.jk
scoreboard players add #q daisukes.jk 500
scoreboard players operation #q daisukes.jk /= #1000 daisukes.jk
execute if score #q daisukes.jk matches 128.. run scoreboard players set #q daisukes.jk 127
execute if score #q daisukes.jk matches ..-128 run scoreboard players set #q daisukes.jk -127
scoreboard players operation #r daisukes.jk = #q daisukes.jk
scoreboard players operation #r daisukes.jk *= #-1 daisukes.jk
scoreboard players operation #r daisukes.jk *= #1000 daisukes.jk
scoreboard players operation #r daisukes.jk += #n daisukes.jk
scoreboard players add #r daisukes.jk 5
scoreboard players operation #r daisukes.jk /= #10 daisukes.jk
execute if score #r daisukes.jk matches 128.. run scoreboard players set #r daisukes.jk 127
execute if score #r daisukes.jk matches ..-128 run scoreboard players set #r daisukes.jk -127
scoreboard players add #q daisukes.jk 128
scoreboard players add #r daisukes.jk 128

# As the player: what this tick costs (standing 10; walking and swimming x5/6 per cm; sprinting x5/3; jumping 400),
# all times #drain (percent) and #mult (tenths: one more every minute)
scoreboard players set #dr daisukes.cw 10
scoreboard players operation #t daisukes.cw = @s daisukes.cw_wk
scoreboard players operation #t daisukes.cw *= #5 daisukes.cw
scoreboard players operation #t daisukes.cw /= #6 daisukes.cw
scoreboard players operation #dr daisukes.cw += #t daisukes.cw
scoreboard players operation #t daisukes.cw = @s daisukes.cw_sr
scoreboard players operation #t daisukes.cw *= #5 daisukes.cw
scoreboard players operation #t daisukes.cw /= #3 daisukes.cw
scoreboard players operation #dr daisukes.cw += #t daisukes.cw
scoreboard players operation #t daisukes.cw = @s daisukes.cw_sw
scoreboard players operation #t daisukes.cw *= #5 daisukes.cw
scoreboard players operation #t daisukes.cw /= #6 daisukes.cw
scoreboard players operation #dr daisukes.cw += #t daisukes.cw
scoreboard players operation #t daisukes.cw = @s daisukes.cw_j
scoreboard players operation #t daisukes.cw *= #400 daisukes.cw
scoreboard players operation #dr daisukes.cw += #t daisukes.cw
scoreboard players set @s daisukes.cw_wk 0
scoreboard players set @s daisukes.cw_sr 0
scoreboard players set @s daisukes.cw_sw 0
scoreboard players set @s daisukes.cw_j 0
# During the intro nothing is spent and free time doesn't run (there's no key yet)
execute if score #intro daisukes.cw matches 1.. run return 0
# Full: nothing is spent (free time)
execute if score @s daisukes.cw_h matches 1.. run return run function daisukes:modifiers/clockwork/hold
execute if score #dr daisukes.cw matches 10001.. run scoreboard players set #dr daisukes.cw 10000
scoreboard players operation #dr daisukes.cw *= #mult daisukes.cw
scoreboard players operation #dr daisukes.cw *= #drain daisukes.cw
scoreboard players operation #dr daisukes.cw /= #1000 daisukes.cw
scoreboard players operation @s daisukes.cw_s -= #dr daisukes.cw
execute if score @s daisukes.cw_s matches ..-1 run scoreboard players set @s daisukes.cw_s 0

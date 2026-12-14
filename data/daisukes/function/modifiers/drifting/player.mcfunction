# As each living player (not spectators), where they are. The first time (or if they just joined), the countdown
# starts now
execute unless score @s daisukes.drifting = @s daisukes.drifting run function daisukes:modifiers/drifting/wait
scoreboard players remove @s daisukes.drifting 1
execute if score @s daisukes.drifting matches ..0 run function daisukes:modifiers/drifting/drift

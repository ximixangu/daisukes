# As each player who can play
execute unless score @s daisukes.heart matches 1.. run function daisukes:modifiers/heartbound/join
scoreboard players operation #me daisukes.heart = @s daisukes.heart
# Not seen for more than a tick (died, was in creative or spectator, had disconnected): their creaking comes back in 5 s
scoreboard players operation #gap daisukes.heart = #now daisukes.heart
scoreboard players operation #gap daisukes.heart -= @s daisukes.heart_l
scoreboard players operation @s daisukes.heart_l = #now daisukes.heart
execute if score #gap daisukes.heart matches 2.. run function daisukes:modifiers/heartbound/absent
execute if entity @s[tag=daisukes.heart_bound] if score #sec daisukes.heart matches 0 run function daisukes:modifiers/heartbound/bound
execute unless entity @s[tag=daisukes.heart_bound] run function daisukes:modifiers/heartbound/waiting

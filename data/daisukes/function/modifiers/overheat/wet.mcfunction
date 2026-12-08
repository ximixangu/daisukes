# As a player touching water, at their feet

# Was burning: goes out at once
execute if score @s daisukes.heat_b matches 1.. run function daisukes:modifiers/overheat/extinguish

# Just entered hot (from 20 %): a soft "tsss", and when fully cooled the chime plays.
# If only lukewarm, nothing (so walking along a stream doesn't make noise at every step)
execute if score @s daisukes.heat_w matches 0 if score @s daisukes.heat >= #hiss daisukes.heat run function daisukes:modifiers/overheat/fx/hiss
execute if score @s daisukes.heat_w matches 0 run scoreboard players set @s daisukes.heat_w 1

# Cools down: the bar goes down (full to empty in #cool_time, 1 s)
execute if score @s daisukes.heat matches 1.. run function daisukes:modifiers/overheat/cool

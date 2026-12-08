# Overheat: out of water you heat up; if the bar fills, you burn until you touch water (or a cauldron with water)
#  heat: each player's heat (0 cold, #max burning) and global values (#...)
#  heat_b: ticks burning (0 = not burning) | heat_w: 0 dry, 1 in water, 2 in water with the chime pending
#  heat_v: bar look (0 hidden, 1-5, see bar/set) | heat_id: each player's bar | heat_d: deaths

# Leftovers from an earlier activation, bars included (usually none)
execute if score #ids daisukes.heat matches 1.. run function daisukes:modifiers/overheat/bar/remove_all
scoreboard objectives remove daisukes.heat
scoreboard objectives remove daisukes.heat_b
scoreboard objectives remove daisukes.heat_w
scoreboard objectives remove daisukes.heat_v
scoreboard objectives remove daisukes.heat_id
scoreboard objectives remove daisukes.heat_d

scoreboard objectives add daisukes.heat dummy
scoreboard objectives add daisukes.heat_b dummy
scoreboard objectives add daisukes.heat_w dummy
scoreboard objectives add daisukes.heat_v dummy
scoreboard objectives add daisukes.heat_id dummy
scoreboard objectives add daisukes.heat_d deathCount

# =====================================================================
#  SETTINGS (in ticks, 20 = 1 s)
# =====================================================================
# Time out of water until overheating and starting to burn
scoreboard players set #max daisukes.heat 320
# Time in water to cool down completely (from a full bar)
scoreboard players set #cool_time daisukes.heat 50
# The burn damage is in burn (1 heart per second)
# =====================================================================

scoreboard players set #2 daisukes.heat 2
scoreboard players set #4 daisukes.heat 4
scoreboard players set #5 daisukes.heat 5
scoreboard players set #20 daisukes.heat 20

# Thresholds: from half they sweat (#warm), from 80 % they smoke (#hot), and from 20 % entering water goes "tsss" (#hiss)
scoreboard players operation #warm daisukes.heat = #max daisukes.heat
scoreboard players operation #warm daisukes.heat /= #2 daisukes.heat
scoreboard players operation #hot daisukes.heat = #max daisukes.heat
scoreboard players operation #hot daisukes.heat *= #4 daisukes.heat
scoreboard players operation #hot daisukes.heat /= #5 daisukes.heat
scoreboard players operation #hiss daisukes.heat = #max daisukes.heat
scoreboard players operation #hiss daisukes.heat /= #5 daisukes.heat

# Heat lost per tick in water
scoreboard players operation #cool daisukes.heat = #max daisukes.heat
scoreboard players operation #cool daisukes.heat /= #cool_time daisukes.heat
execute if score #cool daisukes.heat matches ..0 run scoreboard players set #cool daisukes.heat 1

# Bars created (each player gets theirs when tick first finds them)
scoreboard players set #ids daisukes.heat 0

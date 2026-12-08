# Clockwork: a wind-up key on your back; the spring runs down (faster when you move) and slows you, until you lock up.
# Turn right to wind it. Full: free time (#free); keep turning and it breaks. Values under SETTINGS.
#  daisukes.cw: globals, player number and owner of the key and clocks   daisukes.cw_s: winding (0-24000)   daisukes.cw_y: previous yaw
#  daisukes.cw_h: free time   daisukes.cw_o: overwound   daisukes.cw_t: applied level   daisukes.cw_v: applied look   daisukes.cw_k: key step
#  daisukes.cw_c: turned toward the next click   daisukes.cw_l: last tick seen   daisukes.cw_wk, daisukes.cw_sr, daisukes.cw_sw, daisukes.cw_j: stats (walk, sprint, swim, jump)
scoreboard objectives add daisukes.cw dummy
scoreboard objectives add daisukes.cw_s dummy
scoreboard objectives add daisukes.cw_y dummy
scoreboard objectives add daisukes.cw_h dummy
scoreboard objectives add daisukes.cw_o dummy
scoreboard objectives add daisukes.cw_t dummy
scoreboard objectives add daisukes.cw_v dummy
scoreboard objectives add daisukes.cw_k dummy
scoreboard objectives add daisukes.cw_c dummy
scoreboard objectives add daisukes.cw_l dummy
scoreboard objectives add daisukes.cw_wk minecraft.custom:minecraft.walk_one_cm
scoreboard objectives add daisukes.cw_sr minecraft.custom:minecraft.sprint_one_cm
scoreboard objectives add daisukes.cw_sw minecraft.custom:minecraft.swim_one_cm
scoreboard objectives add daisukes.cw_j minecraft.custom:minecraft.jump
scoreboard players set #now daisukes.cw 0
scoreboard players set #sec daisukes.cw 0
scoreboard players set #ids daisukes.cw 0
scoreboard players set #mult daisukes.cw 10
scoreboard players set #intro daisukes.cw 100
scoreboard players set #2 daisukes.cw 2
scoreboard players set #3 daisukes.cw 3
scoreboard players set #5 daisukes.cw 5
scoreboard players set #6 daisukes.cw 6
scoreboard players set #8 daisukes.cw 8
scoreboard players set #10 daisukes.cw 10
scoreboard players set #12 daisukes.cw 12
scoreboard players set #15 daisukes.cw 15
scoreboard players set #24 daisukes.cw 24
scoreboard players set #40 daisukes.cw 40
scoreboard players set #240 daisukes.cw 240
scoreboard players set #400 daisukes.cw 400
scoreboard players set #450 daisukes.cw 450
scoreboard players set #1000 daisukes.cw 1000
scoreboard players set #1200 daisukes.cw 1200

# =================================== SETTINGS ===================================
# How fast it runs down, in percent (100: standing still, full to empty in 2 minutes; 250: 2.5 times faster; 0: never)
scoreboard players set #drain daisukes.cw 300
# Free time (the green bar) when fully wound, in ticks (400 = 20 s; min 10). At first it counts from when the key appears
scoreboard players set #free daisukes.cw 60
# Locked up: damage of each creak, in tenths (20 = 2, one heart; 0: none), and how often it creaks in ticks (40 = 2 s)
scoreboard players set #frozen daisukes.cw 20
scoreboard players set #frozen_t daisukes.cw 10
# Overwinding: damage when it breaks, in tenths (40 = 4, two hearts; 0: none)
scoreboard players set #snap daisukes.cw 40
# ================================================================================

# Out-of-range values are corrected
execute if score #drain daisukes.cw matches ..-1 run scoreboard players set #drain daisukes.cw 0
execute if score #drain daisukes.cw matches 10001.. run scoreboard players set #drain daisukes.cw 10000
execute unless score #free daisukes.cw matches 10.. run scoreboard players set #free daisukes.cw 10
execute if score #frozen daisukes.cw matches ..-1 run scoreboard players set #frozen daisukes.cw 0
execute unless score #frozen_t daisukes.cw matches 1.. run scoreboard players set #frozen_t daisukes.cw 40
execute if score #snap daisukes.cw matches ..-1 run scoreboard players set #snap daisukes.cw 0
# The full-winding chime: the three notes after, at 3, 6 and 9 ticks
scoreboard players operation #f3 daisukes.cw = #free daisukes.cw
scoreboard players remove #f3 daisukes.cw 3
scoreboard players operation #f6 daisukes.cw = #free daisukes.cw
scoreboard players remove #f6 daisukes.cw 6
scoreboard players operation #f9 daisukes.cw = #free daisukes.cw
scoreboard players remove #f9 daisukes.cw 9
execute store result storage daisukes:clockwork cfg.frozen.d double 0.1 run scoreboard players get #frozen daisukes.cw
execute store result storage daisukes:clockwork cfg.snap.d double 0.1 run scoreboard players get #snap daisukes.cw

# Everyone: a number, their bar and full winding
execute as @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator] run function daisukes:modifiers/clockwork/join

scoreboard objectives add daisukes.heisenberg dummy
scoreboard objectives add daisukes.heis_x dummy
scoreboard objectives add daisukes.heis_y dummy
scoreboard objectives add daisukes.heis_z dummy
scoreboard objectives add daisukes.heis_wait dummy
scoreboard objectives add daisukes.heis_gap dummy

# =====================================================================
#  SETTINGS (in ticks, 20 = 1 s)
#  Standing still, the first jump comes after #first. Each next jump comes #less sooner than the previous one, down to
#  one jump every #min. With 20 / 2 / 2:
#  1 s, 0.9 s, 0.8 s ... 0.1 s, and from there 10 jumps per second until they move
# =====================================================================
scoreboard players set #first daisukes.heisenberg 15
# Min 1
scoreboard players set #less daisukes.heisenberg 5
# Min 1 and smaller than #first
scoreboard players set #min daisukes.heisenberg 5
# Ticks still before the first jump. The next ones start at #first - #less and keep getting shorter
scoreboard players set #first_wait daisukes.heisenberg 15
# =====================================================================

scoreboard players set #9 daisukes.heisenberg 9

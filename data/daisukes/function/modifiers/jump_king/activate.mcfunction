# Jump King. To launch (or bounce) the player, a stick with six enchantments (enchantment/jump_king) goes into the saddle
# slot for a moment (it isn't visible). On leaving spectator mode the game applies its effect at once, which sets the
# player's velocity exactly, on the client too. Velocities in ten-thousandths of a block/tick, heights in hundredths
# of a block
scoreboard objectives add daisukes.jk dummy
scoreboard objectives add daisukes.jk_c dummy
scoreboard objectives add daisukes.jk_t dummy
scoreboard objectives add daisukes.jk_st dummy
scoreboard objectives add daisukes.jk_vx dummy
scoreboard objectives add daisukes.jk_vy dummy
scoreboard objectives add daisukes.jk_vz dummy
scoreboard objectives add daisukes.jk_g dummy
scoreboard objectives add daisukes.jk_y0 dummy
scoreboard objectives add daisukes.jk_ym dummy
scoreboard objectives add daisukes.jk_yl dummy
scoreboard objectives add daisukes.jk_xl dummy
scoreboard objectives add daisukes.jk_zl dummy
scoreboard objectives add daisukes.jk_cx dummy
scoreboard objectives add daisukes.jk_cy dummy
scoreboard objectives add daisukes.jk_cz dummy
scoreboard objectives add daisukes.jk_fr dummy
scoreboard objectives add daisukes.jk_lag dummy
scoreboard objectives add daisukes.jk_acc dummy
scoreboard objectives add daisukes.jk_ox dummy
scoreboard objectives add daisukes.jk_oz dummy
scoreboard objectives add daisukes.jk_dead deathCount
scoreboard objectives add daisukes.jk_left minecraft.custom:minecraft.leave_game

# ================================ SETTINGS ================================
# Ticks the jump can charge (22 = 1.1 s). With #auto 1, it jumps by itself when full (as in Jump King)
scoreboard players set #max daisukes.jk 22
scoreboard players set #auto daisukes.jk 1
# Upward speed, in hundredths of a block/tick: from a tap (30: rises 0.7 blocks) to full charge (100: 6 blocks)
scoreboard players set #v_min daisukes.jk 30
scoreboard players set #v_max daisukes.jk 120
# Speed toward the WASD direction: from a tap (20: under 1 block) to full charge (75: 5 blocks; more if W is held mid-air)
scoreboard players set #h_min daisukes.jk 20
scoreboard players set #h_max daisukes.jk 100
# % of the speed you bounce back with when hitting a wall. 0: no bounce
scoreboard players set #bounce daisukes.jk 0
# Falling more than #splat blocks (normal gravity; more if it's weaker) splats you on the ground for #splat_t ticks: no
# moving or charging. 0: never
scoreboard players set #splat daisukes.jk 10
scoreboard players set #splat_t daisukes.jk 16
# % you squat at full charge; splatted, double. 0: none
scoreboard players set #squat daisukes.jk 15
# ==========================================================================

execute if score #max daisukes.jk matches ..0 run scoreboard players set #max daisukes.jk 1
execute if score #max daisukes.jk matches 61.. run scoreboard players set #max daisukes.jk 60
execute if score #v_max daisukes.jk matches ..0 run scoreboard players set #v_max daisukes.jk 1
execute if score #v_max daisukes.jk matches 301.. run scoreboard players set #v_max daisukes.jk 300
execute if score #v_min daisukes.jk matches ..0 run scoreboard players set #v_min daisukes.jk 1
execute if score #v_min daisukes.jk > #v_max daisukes.jk run scoreboard players operation #v_min daisukes.jk = #v_max daisukes.jk
execute if score #h_max daisukes.jk matches ..-1 run scoreboard players set #h_max daisukes.jk 0
execute if score #h_max daisukes.jk matches 201.. run scoreboard players set #h_max daisukes.jk 200
execute if score #h_min daisukes.jk matches ..-1 run scoreboard players set #h_min daisukes.jk 0
execute if score #h_min daisukes.jk > #h_max daisukes.jk run scoreboard players operation #h_min daisukes.jk = #h_max daisukes.jk
execute if score #bounce daisukes.jk matches ..-1 run scoreboard players set #bounce daisukes.jk 0
execute if score #bounce daisukes.jk matches 101.. run scoreboard players set #bounce daisukes.jk 100
execute if score #splat daisukes.jk matches ..-1 run scoreboard players set #splat daisukes.jk 0
execute if score #splat daisukes.jk matches 1001.. run scoreboard players set #splat daisukes.jk 1000
execute if score #splat_t daisukes.jk matches ..0 run scoreboard players set #splat_t daisukes.jk 1
execute if score #splat_t daisukes.jk matches 201.. run scoreboard players set #splat_t daisukes.jk 200
execute if score #squat daisukes.jk matches ..-1 run scoreboard players set #squat daisukes.jk 0
execute if score #squat daisukes.jk matches 31.. run scoreboard players set #squat daisukes.jk 30

scoreboard players operation #max1 daisukes.jk = #max daisukes.jk
scoreboard players remove #max1 daisukes.jk 1
execute if score #max1 daisukes.jk matches ..0 run scoreboard players set #max1 daisukes.jk 1
scoreboard players set #-1 daisukes.jk -1
scoreboard players set #-6 daisukes.jk -6
scoreboard players set #-98 daisukes.jk -98
scoreboard players set #-100 daisukes.jk -100
scoreboard players set #2 daisukes.jk 2
scoreboard players set #4 daisukes.jk 4
scoreboard players set #10 daisukes.jk 10
scoreboard players set #20 daisukes.jk 20
scoreboard players set #91 daisukes.jk 91
scoreboard players set #294 daisukes.jk 294
scoreboard players set #98 daisukes.jk 98
scoreboard players set #100 daisukes.jk 100
scoreboard players set #180 daisukes.jk 180
scoreboard players set #360 daisukes.jk 360
scoreboard players set #1000 daisukes.jk 1000
scoreboard players set #4199 daisukes.jk 4199
scoreboard players set #7071 daisukes.jk 7071
scoreboard players set #10000 daisukes.jk 10000
scoreboard players set #40000 daisukes.jk 40000
scoreboard players set #40500 daisukes.jk 40500
scoreboard players set #80000 daisukes.jk 80000

# Everyone checks again whether Jump King can work (maybe the world has been reopened by now)
tag @a remove daisukes.jk_ok
tag @a remove daisukes.jk_off

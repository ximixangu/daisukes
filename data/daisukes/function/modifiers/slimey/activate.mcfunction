# Slimey. Whoever lands after falling #min tenths of a block or more shoots up with the speed they hit with, as on a
# slime block (which reverses it), and keeps their sideways speed. How far they fell comes from the fall_one_cm stat,
# which the game adds right on landing if they fell 2 blocks or more (not in water, on a ladder or in cobweb), and which
# the slimey/land advancement corrects on the spot by block (on_land). The push uses Jump King's stick
# (enchantment/jump_king): the same saddle slot trick. Velocities in ten-thousandths of a block/tick. Per player:
# slimey_v, the speed of their last bounce (hundred-thousandths), and slimey_t, how long until it's given up if they
# don't leave the ground
#
# Every mob except slimes (#daisukes:slimey/no_ooze) has Oozing, without particles: it releases two slimes when it
# dies. Those mobs are tagged daisukes.slimey_ooze. Not infinite: it lasts 3 s and is renewed every second (#sec,
# second). An exploding creeper leaves its effects in its cloud, and an infinite Oozing would stick to whoever
# walks in
scoreboard objectives add daisukes.slimey dummy
scoreboard objectives add daisukes.slimey_cm minecraft.custom:minecraft.fall_one_cm
scoreboard objectives add daisukes.slimey_v dummy
scoreboard objectives add daisukes.slimey_t dummy

# ================================ SETTINGS ================================
# Minimum fall to bounce, in tenths of a block (20 = 2 blocks; can't be less: the game doesn't count shorter falls)
scoreboard players set #min daisukes.slimey 20
# Bounce speed, in % of a slime block's (100 = same; 50 = half, and rises a quarter as high)
scoreboard players set #power daisukes.slimey 100
# ==========================================================================

execute if score #min daisukes.slimey matches ..19 run scoreboard players set #min daisukes.slimey 20
execute if score #min daisukes.slimey matches 3001.. run scoreboard players set #min daisukes.slimey 3000
execute if score #power daisukes.slimey matches ..0 run scoreboard players set #power daisukes.slimey 1
execute if score #power daisukes.slimey matches 201.. run scoreboard players set #power daisukes.slimey 200

scoreboard players set #sec daisukes.slimey 0
scoreboard players set #-1 daisukes.slimey -1
scoreboard players set #2 daisukes.slimey 2
scoreboard players set #10 daisukes.slimey 10
scoreboard players set #98 daisukes.slimey 98
scoreboard players set #100 daisukes.slimey 100
scoreboard players set #180 daisukes.slimey 180
scoreboard players set #360 daisukes.slimey 360
scoreboard players set #1000 daisukes.slimey 1000
scoreboard players set #10000 daisukes.slimey 10000
scoreboard players set #40000 daisukes.slimey 40000
scoreboard players set #40500 daisukes.slimey 40500
# #min in centimeters, like the stat
scoreboard players operation #min_cm daisukes.slimey = #min daisukes.slimey
scoreboard players operation #min_cm daisukes.slimey *= #10 daisukes.slimey

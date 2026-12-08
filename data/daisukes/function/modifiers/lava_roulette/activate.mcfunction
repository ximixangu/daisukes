scoreboard objectives add daisukes.lava dummy

# =====================================================================
#  SETTINGS (in ticks, 20 = 1 s)
# =====================================================================
# Rest between rolls
scoreboard players set #rest daisukes.lava 20
# Rest between rolls after a miss
scoreboard players set #rest_fail daisukes.lava 200
# From the roulette picking the block until it starts burning (1 s more on the first roll)
scoreboard players set #warn daisukes.lava 60
# Burning time
scoreboard players set #burn daisukes.lava 240
# Roll from which 2 blocks come up at once
scoreboard players set #double daisukes.lava 3
# The damage is in feet/scorch (1 heart every half second)
# =====================================================================

bossbar add daisukes:lava ""
bossbar set daisukes:lava visible false

# First roll in 3 s; meanwhile, the intro
scoreboard players set #phase daisukes.lava 0
scoreboard players set #round daisukes.lava 0
scoreboard players set #t daisukes.lava 60

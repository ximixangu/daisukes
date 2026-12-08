scoreboard objectives add daisukes.ice_run dummy

# Ticks each ice block lasts before breaking (40 = 2 s)
scoreboard players set #delay daisukes.ice_run 50

# Which blocks turn to ice:
#   0 = the ones under the player's hitbox (the ones holding them up; 1-block trail)
#   1 = the 9 blocks below (3x3 around the player; 3-block trail)
scoreboard players set #area daisukes.ice_run 0

# If it was deactivated a moment ago and comes up again, the pending cleanup is cancelled and the trail goes on
schedule clear daisukes:modifiers/ice_run/cleanup

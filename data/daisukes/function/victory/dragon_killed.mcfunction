# Reward of the victory/dragon_killed advancement, as the player who dealt the final blow.
# The victory doesn't start here (we're in the middle of the hit): victory/watch starts it next tick
advancement revoke @s only daisukes:victory/dragon_killed
execute unless score #engine_active daisukes.engine matches 1 run return 0

tag @s add daisukes.dragon_slayer
scoreboard players set #slain daisukes.victory 1

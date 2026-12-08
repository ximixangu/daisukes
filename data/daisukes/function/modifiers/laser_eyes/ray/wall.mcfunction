# The point is already inside a wall: back to the previous step and forward in eighths to the surface.
# An unloaded chunk ends the beam without hitting anything
execute unless loaded ~ ~ ~ run return 0
scoreboard players remove #dist daisukes.le 7
execute positioned ^ ^ ^-0.875 run function daisukes:modifiers/laser_eyes/ray/fine

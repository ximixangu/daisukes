# New game from zero (menu/new_game and /function daisukes:reset): stops whatever runs and sets everything up as in a
# new world (core/load): time 0, no milestones, Nether and End not visited, no victory or defeat. It does NOT start.
# Settings and disabled modifiers are kept
function daisukes:engine/stop
scoreboard players set #initialized daisukes.engine 0

# The Challenge Mode advancement tab has every modifier and category to discover again (the root and the invisible
# row ends come back on the next tick)
advancement revoke @a from daisukes:gui/root

function daisukes:core/load

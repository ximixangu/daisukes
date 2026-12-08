# Server with Fahare: someone is in the limbo (fahare:limbo), so Fahare is making a new world with another seed
# (core/tick calls this every tick while they're there). Scoreboards and storage belong to the whole server, so the
# game resets here: new game, NOT started, as in a new world.
# In the new world the welcome message comes 2 s after leaving the limbo (core/welcome) and everyone stays frozen
# until someone presses Start (core/lobby)
scoreboard players set #welcome daisukes.timer 40

# Already reset (or never started)
execute unless score #engine_active daisukes.engine matches 1 if score #elapsed daisukes.engine matches ..0 run return 0

function daisukes:engine/stop
function daisukes:engine/progress/init

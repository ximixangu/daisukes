# On world load, on /reload and on a new game (engine/new_game): scoreboards, settings and the modifier registry.
# The challenge never starts by itself: it waits for Start in the menu (dialog daisukes:menu, or
# /function daisukes:start) with everyone frozen (core/lobby). A game in progress (world reopened, /reload) carries
# on as it was, without the intro (engine/resume)

# Scoreboards before the roll (the first roll of a new world used to fail otherwise)
scoreboard objectives add daisukes.timer dummy
scoreboard objectives add daisukes.engine dummy
scoreboard objectives add daisukes.math dummy
scoreboard objectives add daisukes.config dummy
# Shared random teleport (util/teleport: Heisenberg, Chorus Food, Ender Syndrome)
scoreboard objectives add daisukes.tp dummy
# Players joining, new or returning (core/player_join)
scoreboard objectives add daisukes.left minecraft.custom:minecraft.leave_game
# Victory when the Ender Dragon dies (victory/)
scoreboard objectives add daisukes.victory dummy
# Defeat when any player dies (defeat/)
scoreboard objectives add daisukes.deaths deathCount

# Constants
scoreboard players set #2 daisukes.math 2
scoreboard players set #7 daisukes.math 7
scoreboard players set #10 daisukes.math 10
scoreboard players set #page_size daisukes.math 12
scoreboard players set #20 daisukes.math 20
scoreboard players set #60 daisukes.math 60

# Menu buttons (menu/): /trigger works for every player, no cheats or op needed
scoreboard objectives add daisukes.menu trigger
# ...and the clicks don't show up in chat: no command feedback in any world (core/game_rules)
function daisukes:core/game_rules

# =====================================================================
#  SETTINGS
#  What players choose (progression, timing, max, deaths, modifiers) is in the menu and saved in the world:
#  settings/defaults sets it only the first time and settings/apply turns it into engine values.
#  Here are only the milestone constants, written for 1 modifier at the start (more at the start adds the same
#  to every phase). After changing them: /reload
# =====================================================================

# Milestones (engine/progress/mode_milestones):
# 2. Difficulty 2-1: after these seconds (2400 = 40 min) or on entering the Nether, whichever comes first.
#    Changes alternate #alternate_high and #alternate_low (2, 1, 2, 1...). 0 = only the Nether.
#    This time also sets the fallbacks of phases 3 and 4: 4x and 7x (160 and 280 min)
scoreboard players set #alternate_seconds daisukes.config 2400
scoreboard players set #alternate_high daisukes.config 2
scoreboard players set #alternate_low daisukes.config 1

# 3. Once someone has a blaze rod (Into Fire) and someone has traded with a piglin (an adult piglin takes a gold
#    ingot, as in Oh Shiny), in any order
scoreboard players set #nether_goals_count daisukes.config 2

# 4. Difficulty 3-2: these seconds after phase 3 (2400 = 40 min). Alternates #late_high and #late_low (3, 2, 3, 2...)
scoreboard players set #late_seconds daisukes.config 2400
scoreboard players set #late_high daisukes.config 3
scoreboard players set #late_low daisukes.config 2

# 5. On reaching the stronghold (Eye Spy)
scoreboard players set #stronghold_count daisukes.config 3

# 6. In the End (dragon fight)
scoreboard players set #end_count daisukes.config 4

# Seconds of fireworks after the dragon dies. 0 = no fireworks (title and music still play)
scoreboard players set #victory_seconds daisukes.config 80

# Menu settings: defaults the first time (or in a world from before the menu), then the engine values
execute unless score #configured daisukes.config matches 1 run function daisukes:settings/defaults
function daisukes:settings/apply

# =====================================================================

# Game in progress? (world reopened or /reload mid-game) Then it carries on as it was: same active modifiers and same
# time to the next change (engine/resume). Otherwise (new world, stopped, won, new game) nothing of the last roll stays
scoreboard players set #resume daisukes.math 0
execute if score #engine_active daisukes.engine matches 1 if score #initialized daisukes.engine matches 1 if score #elapsed daisukes.engine matches 1.. unless score #victory daisukes.engine matches 1 run scoreboard players set #resume daisukes.math 1

# Countdown boss bar (hidden until the last 5 seconds)
function daisukes:engine/countdown/setup

execute if score #resume daisukes.math matches 0 run function daisukes:engine/clear

data modify storage daisukes:registry modifiers set value []
data remove storage daisukes:registry incompatible
data remove storage daisukes:registry conflicts
data remove storage daisukes:temp pool

function #daisukes:register

# Incompatibilities declared in each register become a two-way table (A not with B => B not with A)
function daisukes:engine/incompat/build

# Game state (time played, Nether, End) is saved in the world: /reload and rejoining don't reset it.
# Only a new world or a new game do (engine/new_game)
execute unless score #initialized daisukes.engine matches 1 run function daisukes:engine/progress/init

# Interval and number of modifiers from the settings and the state (no notices)
function daisukes:engine/progress/recalc

# Victory (victory/watch): count the dragon again from zero
scoreboard players set #dragons_before daisukes.victory 0

# Already won (dragon dead): stays stopped until a new game
execute if score #victory daisukes.engine matches 1 run function daisukes:engine/stop

# #engine_active is saved in the world:
#  - running: carries on WITHOUT title or new roll (engine/resume)
#  - started but not advanced yet (start from the console with nobody online): the intro is still pending (engine/begin)
execute if score #resume daisukes.math matches 1 run function daisukes:engine/resume
execute if score #engine_active daisukes.engine matches 1 if score #elapsed daisukes.engine matches ..0 run function daisukes:engine/begin

# Not started: welcome message with the menu link (core/welcome). On world open the load runs before anyone joins, so
# core/tick shows it 2 s (40 ticks) after someone is online
scoreboard players set #welcome daisukes.timer 0
execute unless score #engine_active daisukes.engine matches 1 if score #elapsed daisukes.engine matches ..0 run scoreboard players set #welcome daisukes.timer 40

# Stops the challenge: the active modifiers are deactivated and no more come up.
# Used by debug/stop (Start resumes), victory/start and defeat/start (until a new game) and engine/new_game.
# It stays stopped when the world is reopened or on /reload too (core/load)
scoreboard players set #engine_active daisukes.engine 0
scoreboard players set #intro daisukes.engine 0
function daisukes:engine/clear

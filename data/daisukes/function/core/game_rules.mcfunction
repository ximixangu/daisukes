# Game rules kept in every world so commands don't fill the chat: no command feedback (send_command_feedback;
# otherwise every menu click shows "Triggered [daisukes.menu] (set value to ...)") and no command block messages
# (command_block_output).
# On a Paper server each world has its own game rules, and Fahare makes the worlds again on every reset with the
# default ones, so this runs on load (core/load) and 2 s after a reset, once the new worlds are there (core/tick).
# To see command results for a while: /gamerule send_command_feedback true (off again on the next reset or /reload)
function daisukes:util/in_worlds {cmd: "gamerule send_command_feedback false"}
function daisukes:util/in_worlds {cmd: "gamerule command_block_output false"}

# Fahare's limbo, where everyone waits during a reset (without Fahare these lines fail and do nothing)
execute in fahare:limbo run gamerule send_command_feedback false
execute in fahare:limbo run gamerule command_block_output false

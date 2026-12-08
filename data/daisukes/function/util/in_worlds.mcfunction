# Macro {cmd: "..."}: runs the command in every playable world. For gamerule, time and weather: in vanilla they're
# server-wide, but on a Paper server each world has its own, and with Fahare the played overworld is
# fahare:overworld (without Fahare that last line fails and does nothing)
$execute in minecraft:overworld run $(cmd)
$execute in minecraft:the_nether run $(cmd)
$execute in minecraft:the_end run $(cmd)
$execute in fahare:overworld run $(cmd)

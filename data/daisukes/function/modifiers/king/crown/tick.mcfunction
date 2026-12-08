# As a crown, where it is (every tick). The state is in tags: king_reign, king_fly (+ king_to_wearer), king_worn or
# king_vacant (see activate)

# From an earlier activation, in a chunk that wasn't loaded: it has no court anymore
execute unless score @s daisukes.king_id matches 1.. run return run function daisukes:modifiers/king/crown/purge

execute if score @s daisukes.king_fx matches 1.. run function daisukes:modifiers/king/crown/jingle

# No King: interregnum countdown (below 0, time waiting for an heir)
execute if entity @s[tag=!daisukes.king_reign] run scoreboard players remove @s daisukes.king 1

execute if entity @s[tag=daisukes.king_reign] run return run function daisukes:modifiers/king/crown/reign
execute if entity @s[tag=daisukes.king_fly] run return run function daisukes:modifiers/king/crown/fly
execute if entity @s[tag=daisukes.king_worn] run function daisukes:modifiers/king/crown/worn

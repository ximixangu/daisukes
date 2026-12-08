# Tags and scores off the loaded mobs. Those in an unloaded chunk keep the tags: they do nothing, and if the modifier
# comes up again, tidy removes them from the far ones
execute as @e[tag=daisukes.em_mob] run function daisukes:modifiers/ender_mobs/untrack
tag @e[tag=daisukes.em_hit] remove daisukes.em_hit
tag @e[tag=daisukes.em_tgt] remove daisukes.em_tgt
tag @a remove daisukes.em_me

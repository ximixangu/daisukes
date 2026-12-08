# As a mob not touched yet (tick, activate). If it was already invisible for another reason (a potion, another
# datapack...) it's never touched (sp_seen). Otherwise it turns invisible, without particles. The Ender Dragon and the
# Wither don't accept effects: they stay visible (sp_seen) and don't scare
execute if predicate daisukes:spooky/invisible run return run tag @s add daisukes.sp_seen
effect give @s minecraft:invisibility infinite 0 true
execute if predicate daisukes:spooky/invisible run return run tag @s add daisukes.sp_hid
tag @s add daisukes.sp_seen

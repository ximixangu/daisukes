# As a mob not touched yet (tick, activate). If it was already invisible for another reason (a potion, another
# datapack...) it's never touched (sp_seen). Otherwise it turns invisible, without particles, for 3 s, renewed every
# second (second): an exploding creeper leaves its effects in its cloud, and an infinite invisibility would stick to
# whoever walks in. The Ender Dragon and the Wither don't accept effects: they stay visible (sp_seen) and don't scare
execute if predicate daisukes:spooky/invisible run return run tag @s add daisukes.sp_seen
effect give @s minecraft:invisibility 3 0 true
execute if predicate daisukes:spooky/invisible run return run tag @s add daisukes.sp_hid
tag @s add daisukes.sp_seen

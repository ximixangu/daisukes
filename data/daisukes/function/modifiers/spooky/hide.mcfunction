# Com a mob que encara no s'havia tocat (tick, activate). Si ja era invisible per una altra cosa (una pocio, un altre
# datapack...) no es toca mai (sp_seen). Si no, es torna invisible, sense particules. El drac de l'End i el Wither no
# admeten efectes: es queden visibles (sp_seen) i no espanten
execute if predicate daisukes:spooky/invisible run return run tag @s add daisukes.sp_seen
effect give @s minecraft:invisibility infinite 0 true
execute if predicate daisukes:spooky/invisible run return run tag @s add daisukes.sp_hid
tag @s add daisukes.sp_seen

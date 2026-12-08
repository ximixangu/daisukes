# On ha esclatat un creeper del jardi: en surten #left grans de polvora disparats cap amunt i enfora (boom/seed)
particle minecraft:item{item: "minecraft:gunpowder"} ~ ~0.5 ~ 0.3 0.3 0.3 0.2 25
playsound minecraft:entity.sniffer.drop_seed hostile @a ~ ~ ~ 1.5 0.7
execute if score #left daisukes.plant matches 1.. run function daisukes:modifiers/power_plants/boom/seed

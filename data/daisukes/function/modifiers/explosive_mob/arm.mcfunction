# As the animal: it carries an invisible TNT on top that explodes after 5.75 s. Glows, hisses and smokes
tag @s add daisukes.kamikaze
effect give @s minecraft:glowing 10 0 true
execute at @s run playsound minecraft:item.goat_horn.sound.2 hostile @a ~ ~ ~ 2 0.7 1
execute at @s run playsound minecraft:entity.tnt.primed hostile @a ~ ~ ~ 1 1

tag @s add daisukes.kamikaze_now
execute at @s summon minecraft:tnt run function daisukes:modifiers/explosive_mob/fuse
tag @s remove daisukes.kamikaze_now

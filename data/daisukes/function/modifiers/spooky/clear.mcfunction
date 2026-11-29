# Tot el que estigui carregat torna a ser com abans: el cap (i l'inventari) de cada jugador, les carbasses de terra i
# els mobs, que es tornen a veure. Els jugadors desconnectats i el que era en chunks sense carregar, quan tornin
# (leftovers)
execute as @a at @s run function daisukes:modifiers/spooky/restore
execute as @e[type=minecraft:item] if items entity @s contents minecraft:carved_pumpkin[minecraft:custom_data~{daisukes_pumpkin: {}}] run function daisukes:modifiers/spooky/unwrap/ground
kill @e[type=minecraft:item_display,tag=daisukes.sp_tmp]
effect clear @e[tag=daisukes.sp_hid] minecraft:invisibility
tag @e[tag=daisukes.sp_hid] remove daisukes.sp_hid
tag @e[tag=daisukes.sp_seen] remove daisukes.sp_seen

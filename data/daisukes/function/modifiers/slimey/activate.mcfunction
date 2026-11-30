# Slimey. Qui toca a terra despres de caure #min decimes de bloc o mes surt disparat cap amunt amb la velocitat amb que
# ha picat, com sobre un bloc de slime (que la gira), i conserva la que porta de costat. Quant ha caigut ho diu
# l'estadistica fall_one_cm, que el joc suma just en tocar a terra si ha caigut 2 blocs o mes (a l'aigua, a una
# escala o a una teranyina no), i que l'avancament slimey/land corregeix alla mateix segons el bloc (on_land). Per
# empenyer-lo es fa servir el pal de Jump King (enchantment/jump_king): el seu mateix truc de la ranura de la cadira.
# Velocitats en deumilesimes de bloc/tick. Per jugador: slimey_v, la velocitat del seu ultim rebot (centmilesimes), i
# slimey_t, quant falta perque es doni per perdut si no surt de terra
scoreboard objectives add daisukes.slimey dummy
scoreboard objectives add daisukes.slimey_cm minecraft.custom:minecraft.fall_one_cm
scoreboard objectives add daisukes.slimey_v dummy
scoreboard objectives add daisukes.slimey_t dummy

# ============================== CONFIGURACIO ==============================
# Caiguda minima per rebotar, en decimes de bloc (20 = 2 blocs; menys no pot ser: el joc no compta caigudes mes curtes)
scoreboard players set #min daisukes.slimey 20
# Velocitat del rebot, en % de la d'un bloc de slime (100 = igual; 50 = la meitat, i puja una quarta part)
scoreboard players set #power daisukes.slimey 100
# ==========================================================================

execute if score #min daisukes.slimey matches ..19 run scoreboard players set #min daisukes.slimey 20
execute if score #min daisukes.slimey matches 3001.. run scoreboard players set #min daisukes.slimey 3000
execute if score #power daisukes.slimey matches ..0 run scoreboard players set #power daisukes.slimey 1
execute if score #power daisukes.slimey matches 201.. run scoreboard players set #power daisukes.slimey 200

scoreboard players set #-1 daisukes.slimey -1
scoreboard players set #2 daisukes.slimey 2
scoreboard players set #10 daisukes.slimey 10
scoreboard players set #98 daisukes.slimey 98
scoreboard players set #100 daisukes.slimey 100
scoreboard players set #180 daisukes.slimey 180
scoreboard players set #360 daisukes.slimey 360
scoreboard players set #1000 daisukes.slimey 1000
scoreboard players set #10000 daisukes.slimey 10000
scoreboard players set #40000 daisukes.slimey 40000
scoreboard players set #40500 daisukes.slimey 40500
# #min en centimetres, com l'estadistica
scoreboard players operation #min_cm daisukes.slimey = #min daisukes.slimey
scoreboard players operation #min_cm daisukes.slimey *= #10 daisukes.slimey

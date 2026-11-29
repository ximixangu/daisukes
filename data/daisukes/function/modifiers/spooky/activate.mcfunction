# Spooky. Cada jugador (no espectador) porta una carbassa tallada amb Curse of Binding: en supervivencia i aventura no
# se la pot treure, i tapa la vista com qualsevol carbassa. El que dugues al cap (casc, cap de mob, res...) no es perd:
# es guarda dins la mateixa carbassa (custom_data daisukes_pumpkin.helmet) i en acabar torna al seu lloc. Si mors, la
# carbassa que cau es converteix en el que guardava (cau on has mort, com hauria caigut el casc) i en reviure en reps
# una de nova (tick).
# A mes, tots els mobs son invisibles (tag daisukes.sp_hid) fins que n'hi ha un massa a prop d'algu: llavors apareix de
# cop amb un crit (scare) i ja es queda visible (tag daisukes.sp_seen)
scoreboard objectives add daisukes.sp dummy
scoreboard objectives add daisukes.sp_cd dummy

# ============================== CONFIGURACIO ==============================
# Distancia, en decimes de bloc, a la qual un mob invisible t'espanta i apareix: 30 = 3 blocs, 25 = 2,5
scoreboard players set #distance daisukes.sp 30
# Temps minim entre dos ensurts d'un mateix jugador, en ticks (40 = 2 s). Mentrestant, els mobs que se li acostin
# segueixen invisibles i apareixen quan s'acaba l'espera. 0: sense espera
scoreboard players set #cooldown daisukes.sp 40
# ==========================================================================

execute if score #distance daisukes.sp matches ..0 run scoreboard players set #distance daisukes.sp 1
execute if score #distance daisukes.sp matches 321.. run scoreboard players set #distance daisukes.sp 320
execute if score #cooldown daisukes.sp matches ..-1 run scoreboard players set #cooldown daisukes.sp 0
execute if score #cooldown daisukes.sp matches 1201.. run scoreboard players set #cooldown daisukes.sp 1200
execute store result storage daisukes:spooky near.d double 0.1 run scoreboard players get #distance daisukes.sp

kill @e[type=minecraft:item_display,tag=daisukes.sp_tmp]
execute as @e[type=minecraft:player,gamemode=!spectator] unless items entity @s armor.head minecraft:carved_pumpkin[minecraft:custom_data~{daisukes_pumpkin: {}}] at @s run function daisukes:modifiers/spooky/wear
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/spooky/intro

# Els mobs desapareixen en una bufada de fum. El primer ensurt no arriba fins passada l'espera: que no coincideixi amb
# la carbassa
execute as @e[type=!minecraft:player,type=!#daisukes:non_mob,tag=!daisukes.sp_hid,tag=!daisukes.sp_seen] run function daisukes:modifiers/spooky/hide
execute at @e[tag=daisukes.sp_hid] run particle minecraft:large_smoke ~ ~0.6 ~ 0.25 0.4 0.25 0.01 8
scoreboard players operation @a daisukes.sp_cd = #cooldown daisukes.sp

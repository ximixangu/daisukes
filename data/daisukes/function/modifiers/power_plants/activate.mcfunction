# Power Plants. Al voltant de cada jugador en supervivencia o aventura surten mates de brots de creeper (patch/), sobre
# terra de veritat (#daisukes:power_plants/soil) i a la vista. Un brot (daisukes.plant_root) es un creeper petit sense IA:
# no es mou ni pot esclatar, i te mig cor (un sol cop l'arrenca). Creix un 1 % cada #root_step ticks i, a la mida d'un
# creeper, s'arrenca de terra (grow/bloom) i va a per tu. Arrencat (daisukes.plant_grown), continua creixent un 1 % cada
# #grow_step ticks fins a #max_size, i a cada fase (normal, gran, gegant) esclata mes fort, amb la metxa mes llarga, mes
# vida i mes lent (cfg.stage1-3). Quan esclata, el nuvol d'efectes que deixa (porta l'efecte luck, que diu la fase)
# escampa grans de polvora (boom/); els que ningu recull i cauen sobre terra de veritat arrelen al cap de 3 s (seed/).
# Els creepers normals a prop dels jugadors tambe entren al jardi (adopt). Quan s'acaba, tot el jardi es marceix (clear).
#
#  daisukes.plant: configuracio i valors globals (#...), i el compte enrere de cada jugador fins a la seva propera mata
#  daisukes.plant_n: mates que han sortit a cada jugador (com mes, mes grosses)
#  daisukes.plant_s: mida de cada creeper del jardi, en centesimes (100 = un creeper normal)
#  daisukes.plant_g: fase de cada creeper del jardi (0 brot, 1 normal, 2 gran, 3 gegant)
#  daisukes.plant_a: ticks que fa que existeix cada gra de polvora | daisukes.plant_t: ticks que fa que es a terra
# Etiquetes: daisukes.plant (tot el jardi), plant_root (brot), plant_grown (arrencat), plant_charged (carregat),
# plant_new (temporal), plant_seed (gra de polvora), plant_skip (creeper amb nom o sense IA: no s'hi toca),
# plant_cloud (nuvol d'efectes ja mirat)
scoreboard objectives add daisukes.plant dummy
scoreboard objectives add daisukes.plant_n dummy
scoreboard objectives add daisukes.plant_s dummy
scoreboard objectives add daisukes.plant_g dummy
scoreboard objectives add daisukes.plant_a dummy
scoreboard objectives add daisukes.plant_t dummy

# ============================== CONFIGURACIO ==============================
# Mates de brots, a cada jugador: ticks fins a la primera (60 = 3 s) i entre una i la seguent (a l'atzar entre
# #gap_min i #gap_max: 140-180 = 7-9 s)
scoreboard players set #first daisukes.plant 60
scoreboard players set #gap_min daisukes.plant 140
scoreboard players set #gap_max daisukes.plant 180
# Brots de la primera mata, cada quantes mates n'hi ha un mes i com a molt quants (1, 1, 1, 2, 2, 2, 3, 3...)
scoreboard players set #patch daisukes.plant 1
scoreboard players set #grow daisukes.plant 3
scoreboard players set #patch_max daisukes.plant 3
# Distancia (blocs) del jugador a la mata
scoreboard players set #dmin daisukes.plant 5
scoreboard players set #dmax daisukes.plant 14
# Topalls, a 48 blocs d'un jugador: brots arrelats, i creepers del jardi en total. Les mates nomes omplen el que hi
# falta, i els grans de polvora que no hi caben queden com a polvora normal
scoreboard players set #roots_max daisukes.plant 8
scoreboard players set #garden_max daisukes.plant 14
# Mida del brot quan surt, en centesimes de creeper (30 = 0,3), i ticks per creixer un 1 % mentre es arrelat
# (4: de 30 a 100 en 280 ticks, 14 s)
scoreboard players set #seed_size daisukes.plant 30
scoreboard players set #root_step daisukes.plant 4
# Un cop arrencat: ticks per creixer un 1 % (12: de 100 a 200 en 60 s) i mida maxima (200 = el doble d'un creeper)
scoreboard players set #grow_step daisukes.plant 12
scoreboard players set #max_size daisukes.plant 200
# Mida a partir de la qual es gran (fase 2) i gegant (fase 3)
scoreboard players set #stage2 daisukes.plant 135
scoreboard players set #stage3 daisukes.plant 170
# Cada fase: radi de l'esclat (r; un creeper 3, la TNT 4), radi si esta carregat (rc: un llamp, o Overcharge, dobla
# l'esclat; amb 3 fa 6, com qualsevol creeper carregat), metxa en ticks (fuse; 30 = 1,5 s), vida (hp) i velocitat
# (speed; un creeper, 0.25). Enters, menys speed; r i rc fins a 127
data modify storage daisukes:power_plants cfg.stage1 set value {r: 3, rc: 3, fuse: 30, hp: 20, speed: 0.25}
data modify storage daisukes:power_plants cfg.stage2 set value {r: 4, rc: 3, fuse: 40, hp: 30, speed: 0.22}
data modify storage daisukes:power_plants cfg.stage3 set value {r: 5, rc: 3, fuse: 50, hp: 40, speed: 0.19}
# Distancia (blocs) a la qual un creeper arrencat et veu i et segueix (un creeper normal: 16)
data modify storage daisukes:power_plants cfg.follow set value 32
# Grans de polvora que escampa cada esclat segons la fase, i ticks a terra fins que un gra arrela (60 = 3 s)
scoreboard players set #seeds1 daisukes.plant 2
scoreboard players set #seeds2 daisukes.plant 3
scoreboard players set #seeds3 daisukes.plant 4
scoreboard players set #take_root daisukes.plant 60
# ==========================================================================

# Valors fora de mida
execute if score #first daisukes.plant matches ..0 run scoreboard players set #first daisukes.plant 1
execute if score #gap_min daisukes.plant matches ..19 run scoreboard players set #gap_min daisukes.plant 20
execute if score #gap_max daisukes.plant < #gap_min daisukes.plant run scoreboard players operation #gap_max daisukes.plant = #gap_min daisukes.plant
execute if score #patch daisukes.plant matches ..0 run scoreboard players set #patch daisukes.plant 1
execute if score #grow daisukes.plant matches ..0 run scoreboard players set #grow daisukes.plant 1
execute if score #patch_max daisukes.plant < #patch daisukes.plant run scoreboard players operation #patch_max daisukes.plant = #patch daisukes.plant
execute if score #patch_max daisukes.plant matches 11.. run scoreboard players set #patch_max daisukes.plant 10
execute if score #dmin daisukes.plant matches ..2 run scoreboard players set #dmin daisukes.plant 3
execute if score #dmin daisukes.plant matches 33.. run scoreboard players set #dmin daisukes.plant 32
execute if score #dmax daisukes.plant < #dmin daisukes.plant run scoreboard players operation #dmax daisukes.plant = #dmin daisukes.plant
execute if score #dmax daisukes.plant matches 33.. run scoreboard players set #dmax daisukes.plant 32
execute if score #roots_max daisukes.plant matches ..-1 run scoreboard players set #roots_max daisukes.plant 0
execute if score #garden_max daisukes.plant matches ..-1 run scoreboard players set #garden_max daisukes.plant 0
execute if score #seed_size daisukes.plant matches ..6 run scoreboard players set #seed_size daisukes.plant 7
execute if score #seed_size daisukes.plant matches 100.. run scoreboard players set #seed_size daisukes.plant 99
execute if score #root_step daisukes.plant matches ..0 run scoreboard players set #root_step daisukes.plant 1
execute if score #grow_step daisukes.plant matches ..0 run scoreboard players set #grow_step daisukes.plant 1
execute if score #max_size daisukes.plant matches ..99 run scoreboard players set #max_size daisukes.plant 100
execute if score #max_size daisukes.plant matches 1601.. run scoreboard players set #max_size daisukes.plant 1600
execute if score #stage2 daisukes.plant matches ..100 run scoreboard players set #stage2 daisukes.plant 101
execute if score #stage3 daisukes.plant < #stage2 daisukes.plant run scoreboard players operation #stage3 daisukes.plant = #stage2 daisukes.plant
execute if score #seeds1 daisukes.plant matches ..-1 run scoreboard players set #seeds1 daisukes.plant 0
execute if score #seeds2 daisukes.plant matches ..-1 run scoreboard players set #seeds2 daisukes.plant 0
execute if score #seeds3 daisukes.plant matches ..-1 run scoreboard players set #seeds3 daisukes.plant 0
execute if score #seeds1 daisukes.plant matches 11.. run scoreboard players set #seeds1 daisukes.plant 10
execute if score #seeds2 daisukes.plant matches 11.. run scoreboard players set #seeds2 daisukes.plant 10
execute if score #seeds3 daisukes.plant matches 11.. run scoreboard players set #seeds3 daisukes.plant 10
execute if score #take_root daisukes.plant matches ..0 run scoreboard players set #take_root daisukes.plant 1

# Derivats: amplada dels intervals a l'atzar, mida del brot (per a summon), quan comenca a remenar-se (els ultims 12 %)
# i constants
scoreboard players operation #gap_span daisukes.plant = #gap_max daisukes.plant
scoreboard players operation #gap_span daisukes.plant -= #gap_min daisukes.plant
scoreboard players add #gap_span daisukes.plant 1
scoreboard players operation #d_span daisukes.plant = #dmax daisukes.plant
scoreboard players operation #d_span daisukes.plant -= #dmin daisukes.plant
scoreboard players add #d_span daisukes.plant 1
execute store result storage daisukes:power_plants cfg.seed double 0.01 run scoreboard players get #seed_size daisukes.plant
scoreboard players set #twitch daisukes.plant 88
scoreboard players set #2 daisukes.plant 2
scoreboard players set #10 daisukes.plant 10
scoreboard players set #17 daisukes.plant 17
data modify storage daisukes:power_plants fling set value [0.0d, 0.0d, 0.0d]
scoreboard players set #clock daisukes.plant 0
scoreboard players set #sec daisukes.plant 0
execute store result score #diff daisukes.plant run difficulty

# Ja s'ha activat (tick ho mira: si el pack s'actualitza a mitja partida amb el modificador actiu, falta aixo)
data modify storage daisukes:power_plants ready set value true

# Restes d'una activacio anterior que fossin en chunks carregats
function daisukes:modifiers/power_plants/clear

# Entrada: la terra brota al voltant de cadascu
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/power_plants/intro

# Zombie Tsunami. Tempesta tot el temps (de dia els zombis no es cremen) i l'horda arriba per onades a cada jugador
# (wave/): primer se senten els gemecs de la banda d'on vindra i un cop de porta, i al cap de 3 s surt d'alla, a uns
# 20 blocs (a les galeries i les mines, pel passadis), i va de dret cap a ell. Cada onada es mes gran que l'anterior,
# fins a un maxim, i n'hi ha una cada 18-22 s. Son els zombis de cada lloc, tal com surten
# de normal (amb el que portin): husks al desert, ofegats a l'aigua, porquins zombificats enfadats al Nether. A partir
# de la tercera onada, de tant en tant, amb un genet al capdavant (crest/).
# Els de l'horda (tag daisukes.zt) corren mes, et veuen de mes lluny i tomben portes de fusta (en dificil). Si no
# saben on ets, el jugador mes proper els "toca" i ho saben ells i tots els del voltant (horde/hunt). En acabar, es
# marceixen (clear)
#
#  daisukes.zt: rellotge i valors globals (#...), i el compte enrere de l'onada de cada jugador
#  daisukes.zt_n: onades que ha rebut cada jugador | daisukes.zt_dir: d'on li vindra la propera (graus; -1, de tot
#  arreu; -2, no vindra)
#  daisukes.zt_v: veu dels gemecs (1 zombi, 2 ofegat, 3 husk, 4 porqui zombificat) | daisukes.zt_g: gracia (segons)
scoreboard objectives add daisukes.zt dummy
scoreboard objectives add daisukes.zt_n dummy
scoreboard objectives add daisukes.zt_dir dummy
scoreboard objectives add daisukes.zt_v dummy
scoreboard objectives add daisukes.zt_g dummy

# ============================== CONFIGURACIO ==============================
# Primera onada: ticks des que s'activa fins que arriba (70 = 3,5 s)
scoreboard players set #first daisukes.zt 70
# Entre onades: ticks a l'atzar entre #gap_min i #gap_max (360-440 = 18-22 s)
scoreboard players set #gap_min daisukes.zt 360
scoreboard players set #gap_max daisukes.zt 440
# Avis: ticks abans de cada onada en que comencen els gemecs (60 = 3 s) i en que pica la porta (25)
scoreboard players set #warn daisukes.zt 60
scoreboard players set #bang daisukes.zt 25
# Onades a l'Overworld i a l'End: quants zombis porta la primera, quants mes cada onada i el maxim
scoreboard players set #size daisukes.zt 3
scoreboard players set #grow daisukes.zt 1
scoreboard players set #size_max daisukes.zt 8
# Horda: zombis de les onades a 48 blocs d'un jugador, com a molt. Una onada nova nomes omple el que falta
scoreboard players set #horde_max daisukes.zt 12
# Al Nether, mes petites: els porquins zombificats enfadats ja criden els del voltant
scoreboard players set #n_size daisukes.zt 2
scoreboard players set #n_grow daisukes.zt 1
scoreboard players set #n_size_max daisukes.zt 5
scoreboard players set #n_horde_max daisukes.zt 8
# Genet al capdavant (nomes a l'Overworld): a partir de quina onada i amb quina probabilitat (%). 0: mai
scoreboard players set #crest_from daisukes.zt 3
scoreboard players set #crest_chance daisukes.zt 35
# Segons que tenen els zombis nous per trobar-te sols, abans que el jugador mes proper els "toqui" (horde/hunt)
scoreboard players set #grace daisukes.zt 3
# Velocitat de mes dels adults (els petits ja corren prou): 0.4 = un 40 %, corren mes que tu caminant i menys que
# esprintant. Els porquins zombificats, que enfadats ja van una mica mes de pressa: 0.15. Abast per veure't: +13
# blocs (de 35 a 48; els porquins zombificats no, que criden els del voltant fins on veuen)
data modify storage daisukes:zombie_tsunami cfg set value {speed: 0.4, piglin_speed: 0.15, follow: 13}
# ==========================================================================

# Valors que no tenen sentit: els gemecs han de poder sonar abans de cada onada
execute if score #warn daisukes.zt matches ..1 run scoreboard players set #warn daisukes.zt 2
execute if score #bang daisukes.zt matches ..0 run scoreboard players set #bang daisukes.zt 1
execute if score #bang daisukes.zt >= #warn daisukes.zt run scoreboard players operation #bang daisukes.zt = #warn daisukes.zt
execute if score #bang daisukes.zt >= #warn daisukes.zt run scoreboard players remove #bang daisukes.zt 1
execute if score #first daisukes.zt <= #warn daisukes.zt run scoreboard players operation #first daisukes.zt = #warn daisukes.zt
execute if score #first daisukes.zt <= #warn daisukes.zt run scoreboard players add #first daisukes.zt 1
execute if score #gap_min daisukes.zt <= #warn daisukes.zt run scoreboard players operation #gap_min daisukes.zt = #warn daisukes.zt
execute if score #gap_min daisukes.zt <= #warn daisukes.zt run scoreboard players add #gap_min daisukes.zt 1
execute if score #gap_max daisukes.zt < #gap_min daisukes.zt run scoreboard players operation #gap_max daisukes.zt = #gap_min daisukes.zt
execute if score #size daisukes.zt matches ..0 run scoreboard players set #size daisukes.zt 1
execute if score #n_size daisukes.zt matches ..0 run scoreboard players set #n_size daisukes.zt 1
execute if score #grow daisukes.zt matches ..-1 run scoreboard players set #grow daisukes.zt 0
execute if score #n_grow daisukes.zt matches ..-1 run scoreboard players set #n_grow daisukes.zt 0
execute if score #size_max daisukes.zt < #size daisukes.zt run scoreboard players operation #size_max daisukes.zt = #size daisukes.zt
execute if score #n_size_max daisukes.zt < #n_size daisukes.zt run scoreboard players operation #n_size_max daisukes.zt = #n_size daisukes.zt

# Derivats: amplada de l'atzar entre onades, onada (comptant des de 0) a partir de la qual pot venir un genet, 45 i 360
scoreboard players operation #gap_span daisukes.zt = #gap_max daisukes.zt
scoreboard players operation #gap_span daisukes.zt -= #gap_min daisukes.zt
scoreboard players add #gap_span daisukes.zt 1
scoreboard players operation #crest_n daisukes.zt = #crest_from daisukes.zt
scoreboard players remove #crest_n daisukes.zt 1
scoreboard players set #45 daisukes.zt 45
scoreboard players set #360 daisukes.zt 360
scoreboard players set #t daisukes.zt 0

# Tempesta tot el temps: de dia, els zombis de l'Overworld no es cremen
function daisukes:util/in_worlds {cmd: "weather thunder"}
function daisukes:util/in_worlds {cmd: "gamerule advance_weather false"}

# La primera onada de cadascu (qui entri mes tard la tindra en entrar: player)
execute as @a run function daisukes:modifiers/zombie_tsunami/wave/start

# Restes d'una activacio anterior que fossin en chunks carregats
function daisukes:modifiers/zombie_tsunami/clear

data modify storage daisukes:zombie_tsunami ready set value 1b

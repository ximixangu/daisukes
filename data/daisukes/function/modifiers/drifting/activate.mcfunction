# Drifting. Cada jugador, quan se li acaba el compte enrere (daisukes.drifting, en ticks), de cop mira just amunt o
# just avall (drift), i en comenca un altre d'entre #min i #max segons a l'atzar (wait). Nomes es gira el cap: rotate
# no mou el jugador ni li treu la velocitat, i amb ~ la direccio horitzontal es la que ja tenia
scoreboard objectives add daisukes.drifting dummy

# ============================== CONFIGURACIO ==============================
# Segons entre un cop i el seguent: a l'atzar, entre #min i #max (a cada jugador, el seu)
scoreboard players set #min daisukes.drifting 3
scoreboard players set #max daisukes.drifting 10
# ==========================================================================

execute if score #min daisukes.drifting matches ..0 run scoreboard players set #min daisukes.drifting 1
execute if score #min daisukes.drifting matches 3601.. run scoreboard players set #min daisukes.drifting 3600
execute if score #max daisukes.drifting matches 3601.. run scoreboard players set #max daisukes.drifting 3600
execute if score #max daisukes.drifting < #min daisukes.drifting run scoreboard players operation #max daisukes.drifting = #min daisukes.drifting

# En ticks: el minim (#min_t) i quants valors hi ha fins al maxim (#span)
scoreboard players set #20 daisukes.drifting 20
scoreboard players operation #min_t daisukes.drifting = #min daisukes.drifting
scoreboard players operation #min_t daisukes.drifting *= #20 daisukes.drifting
scoreboard players operation #span daisukes.drifting = #max daisukes.drifting
scoreboard players operation #span daisukes.drifting -= #min daisukes.drifting
scoreboard players operation #span daisukes.drifting *= #20 daisukes.drifting
scoreboard players add #span daisukes.drifting 1

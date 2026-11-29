scoreboard objectives add daisukes.potato2 dummy
scoreboard objectives add daisukes.potato2_hit minecraft.custom:minecraft.damage_dealt
scoreboard players set #20 daisukes.potato2 20
# Temps de la patata segons els jugadors d'ara: 12 s, o 20 s si nomes n'hi ha un
execute store result score #players daisukes.potato2 if entity @a[gamemode=!spectator]
scoreboard players set #full daisukes.potato2 240
execute if score #players daisukes.potato2 matches ..1 run scoreboard players set #full daisukes.potato2 400

# Comptador del portador: una barra de 10 segments que nomes veu ell
bossbar add daisukes:potato {"text": "Hot Potato", "color": "gold"}
bossbar set daisukes:potato style notched_10
execute store result bossbar daisukes:potato max run scoreboard players get #full daisukes.potato2

# La primera patata surt despres de 5 s
scoreboard players set #phase daisukes.potato2 0
scoreboard players set #time daisukes.potato2 100

scoreboard objectives add daisukes.potato2 dummy
scoreboard objectives add daisukes.potato2_hit minecraft.custom:minecraft.damage_dealt
scoreboard players set #20 daisukes.potato2 20
# Potato time by current player count: 12 s, or 20 s if there's only one
execute store result score #players daisukes.potato2 if entity @a[gamemode=!spectator]
scoreboard players set #full daisukes.potato2 240
execute if score #players daisukes.potato2 matches ..1 run scoreboard players set #full daisukes.potato2 400

# Holder's countdown: a 10-segment bar only they see
bossbar add daisukes:potato {text: "Hot Potato", color: "gold"}
bossbar set daisukes:potato style notched_10
execute store result bossbar daisukes:potato max run scoreboard players get #full daisukes.potato2

# The first potato comes after 5 s
scoreboard players set #phase daisukes.potato2 0
scoreboard players set #time daisukes.potato2 100

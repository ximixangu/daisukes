scoreboard objectives add daisukes.hot_potato dummy
scoreboard objectives add daisukes.hot_potato_hit minecraft.custom:minecraft.damage_dealt
scoreboard players set #20 daisukes.hot_potato 20
# Potato time by current player count: 12 s, or 20 s if there's only one
execute store result score #players daisukes.hot_potato if entity @a[gamemode=!spectator]
scoreboard players set #full daisukes.hot_potato 240
execute if score #players daisukes.hot_potato matches ..1 run scoreboard players set #full daisukes.hot_potato 400

# Holder's countdown: a 10-segment bar only they see
bossbar add daisukes:hot_potato {text: "Hot Potato", color: "gold"}
bossbar set daisukes:hot_potato style notched_10
execute store result bossbar daisukes:hot_potato max run scoreboard players get #full daisukes.hot_potato

# The first potato comes after 5 s
scoreboard players set #phase daisukes.hot_potato 0
scoreboard players set #time daisukes.hot_potato 100

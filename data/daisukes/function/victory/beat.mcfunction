# Every half second from the full title (victory/reveal) until the fireworks and the song are over
scoreboard players add #beat daisukes.victory 1

# Fireworks and confetti around every living player (not the dead nor those watching the end credits)
execute if score #beat daisukes.victory < #fireworks_beats daisukes.victory as @e[type=minecraft:player] at @s run function daisukes:victory/sparkle
execute if score #beat daisukes.victory = #fireworks_beats daisukes.victory run function daisukes:victory/finale

# Music: the "chirp" disc at 10 s, once the dragon's death animation (and roar) is over.
# Volume 4: heard well up to 64 blocks from where it starts, even if the player moves
execute if score #beat daisukes.victory matches 18 as @e[type=minecraft:player] at @s run playsound minecraft:music_disc.chirp record @s ~ ~ ~ 4 1
execute if score #beat daisukes.victory matches 19..390 run function daisukes:victory/credits_check

execute if score #beat daisukes.victory < #beat_end daisukes.victory run schedule function daisukes:victory/beat 10t replace

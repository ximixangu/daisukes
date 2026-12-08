# Victory animation (victory/start; to test it without ending the game: /function daisukes:debug/victory)
#  - "VICTORY!" letter by letter on a rising scale, then the full title with the fanfare (victory/title)
#  - For #victory_seconds, fireworks and confetti around every player every half second (victory/beat)
#  - At 10 s, once the dragon's death animation is over, the "chirp" disc plays
scoreboard players set #title_step daisukes.victory 0
scoreboard players set #beat daisukes.victory 0

# A round of fireworks every half second: 2 per second of #victory_seconds
scoreboard players operation #fireworks_beats daisukes.victory = #victory_seconds daisukes.config
scoreboard players operation #fireworks_beats daisukes.victory += #victory_seconds daisukes.config

# The loop runs until the song ends (starts at beat 18 and lasts 185 s = 370 beats), or the fireworks if longer
scoreboard players set #beat_end daisukes.victory 392
scoreboard players operation #beat_end daisukes.victory > #fireworks_beats daisukes.victory

stopsound @a record minecraft:music_disc.chirp
title @a reset
title @a times 0t 2s 10t
schedule clear daisukes:victory/beat
schedule function daisukes:victory/title 1t replace

# As a player who just changed size (daisukes.km_s): the next step's size and the mass it needs, the max health of mobs
# they can crush, the sounds and the attributes

# Next step: +#step % (at least +1), up to #max
scoreboard players operation #t daisukes.km = @s daisukes.km_s
scoreboard players operation #t daisukes.km *= #step daisukes.km
scoreboard players operation #t daisukes.km /= #100 daisukes.km
scoreboard players operation #t daisukes.km > #1 daisukes.km
scoreboard players operation #t daisukes.km += @s daisukes.km_s
scoreboard players operation #t daisukes.km < #max daisukes.km
scoreboard players operation @s daisukes.km_next = #t daisukes.km

# Mass needed: #body x (volume - 1), with volume = size^3 (all in hundredths)
scoreboard players operation #v daisukes.km = #t daisukes.km
scoreboard players operation #v daisukes.km *= #t daisukes.km
scoreboard players operation #v daisukes.km /= #100 daisukes.km
scoreboard players operation #v daisukes.km *= #t daisukes.km
scoreboard players operation #v daisukes.km /= #100 daisukes.km
scoreboard players remove #v daisukes.km 100
scoreboard players operation #v daisukes.km *= #body daisukes.km
scoreboard players operation #v daisukes.km /= #100 daisukes.km
scoreboard players operation @s daisukes.km_need = #v daisukes.km

# Health of crushed mobs: #mobs per +1 of size
scoreboard players operation #g daisukes.km = @s daisukes.km_s
scoreboard players remove #g daisukes.km 100
scoreboard players operation @s daisukes.km_hp = #g daisukes.km
scoreboard players operation @s daisukes.km_hp *= #mobs daisukes.km
scoreboard players operation @s daisukes.km_hp /= #100 daisukes.km

# Sounds, in hundredths. Footsteps: volume 0.35 + 0.15 per +1 (max 1) and pitch 1.1 - 0.15 per +1. Growing: pitch
# 1.8 - 0.45 per +1. Pitches at least 0.5
scoreboard players operation @s daisukes.km_vol = #g daisukes.km
scoreboard players operation @s daisukes.km_vol *= #15 daisukes.km
scoreboard players operation @s daisukes.km_vol /= #100 daisukes.km
scoreboard players add @s daisukes.km_vol 35
scoreboard players operation @s daisukes.km_vol < #100 daisukes.km
scoreboard players operation #p daisukes.km = #g daisukes.km
scoreboard players operation #p daisukes.km *= #15 daisukes.km
scoreboard players operation #p daisukes.km /= #100 daisukes.km
scoreboard players set @s daisukes.km_pit 110
scoreboard players operation @s daisukes.km_pit -= #p daisukes.km
scoreboard players operation @s daisukes.km_pit > #50 daisukes.km
scoreboard players operation #p daisukes.km = #g daisukes.km
scoreboard players operation #p daisukes.km *= #45 daisukes.km
scoreboard players operation #p daisukes.km /= #100 daisukes.km
scoreboard players set @s daisukes.km_pop 180
scoreboard players operation @s daisukes.km_pop -= #p daisukes.km
scoreboard players operation @s daisukes.km_pop > #50 daisukes.km

function daisukes:modifiers/katamari/attr/apply
